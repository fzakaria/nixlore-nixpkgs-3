From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linuxcnc: init at 2.9.10
Date: Sat, 25 Apr 2026 13:03:12 +0000
Message-ID: <513364.patch.767a0293ec35@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364/commits/767a0293ec352be2884337c66ed93e9b619b0d3b
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260425130312.8B1fL60__Jct1wM_jY2m-TjYpveeG11_gamDphUZtOQ@z>

This adds the LinuxCNC package. The package is quite messy, as LinuxCNC
contains a mixture of GTK, TCL, QT, Python, C and C++ programs and GUI
components.

Most notably, this package has to use an opt-in impure mechanism
for setuid wrappers (using symlinks pointing out of the store into
`/run/wrappers/bin`) as LinuxCNC itself checks if the executables
in LINUXCNC_HOME are setuid wrapped. Notably, as LINUXCNC_HOME is
also used to find assets, we can not just overwrite the environment
variable for the setuid wrapper. But the check also does not verify
$0 to have setuid, but rather `$LINUXCNC_HOME/bin/rtapi_app`.
There is an environment variable supposed to override these checks
(`LINUXCNC_FORCE_REALTIME`), but it doesn't work (upstream issue:
https://github.com/LinuxCNC/linuxcnc/issues/3928)

Also, the _modern_ LinuxCNC GUI (QtDragon) uses an olt qtwebkit severed
by CVEs. As a compromise, this is an opt-in feature. Use needs to
decide for themselves whether they are willing to take the risk of the
associated CVEs.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 .../linuxcnc/backport-pr4160-to-2.9.8.patch   | 253 +++++++++++
 .../fix-hardcoded-executable-paths.patch      |  26 ++
 pkgs/by-name/li/linuxcnc/package.nix          | 395 ++++++++++++++++++
 3 files changed, 674 insertions(+)
 create mode 100644 pkgs/by-name/li/linuxcnc/backport-pr4160-to-2.9.8.patch
 create mode 100644 pkgs/by-name/li/linuxcnc/fix-hardcoded-executable-paths.patch
 create mode 100644 pkgs/by-name/li/linuxcnc/package.nix

diff --git a/pkgs/by-name/li/linuxcnc/backport-pr4160-to-2.9.8.patch b/pkgs/by-name/li/linuxcnc/backport-pr4160-to-2.9.8.patch
new file mode 100644
index 000000000000..8a8578354d6a
--- /dev/null
+++ b/pkgs/by-name/li/linuxcnc/backport-pr4160-to-2.9.8.patch
@@ -0,0 +1,253 @@
+diff --git a/src/emc/motion/command.c b/src/emc/motion/command.c
+index 0b79061d39..a0f36649b6 100644
+--- a/src/emc/motion/command.c
++++ b/src/emc/motion/command.c
+@@ -505,6 +505,22 @@ void emcmotCommandHandler_locked(void *arg, long servo_period)
+ 	    if (GET_MOTION_TELEOP_FLAG()) {
+                 axis_jog_abort_all(0);
+ 	    } else if (GET_MOTION_COORD_FLAG()) {
++		/* If motion was being held waiting for spindle at-speed, the
++		   operator most likely aborted because the machine sat idle
++		   with no obvious reason. Tell them why, loudly. A wait that
++		   never released after a spindle stop almost always means
++		   spindle.N.at-speed is not wired, or does not go true once the
++		   spindle has actually stopped. */
++		if (MOTION_ID_VALID(emcmotInternal->coord_tp.spindle.waiting_for_atspeed)) {
++			for (spindle_num = 0; spindle_num < emcmotConfig->numSpindles; spindle_num++) {
++				if (emcmotStatus->spindle_status[spindle_num].state == 0 && !emcmotStatus->spindle_status[spindle_num].at_speed) {
++					reportError(_("Aborted while waiting for spindle %d at-speed after a spindle stop. "
++						"Check that spindle.%d.at-speed is connected and goes true once the spindle has stopped."),
++						spindle_num, spindle_num);
++					break;
++				}
++			}
++		}
+ 		tpAbort(&emcmotInternal->coord_tp);
+ 	    } else {
+ 		for (joint_num = 0; joint_num < ALL_JOINTS; joint_num++) {
+@@ -528,6 +544,8 @@ void emcmotCommandHandler_locked(void *arg, long servo_period)
+ 		SET_JOINT_FAULT_FLAG(joint, 0);
+ 	    }
+ 	    emcmotStatus->paused = 0;
++			/* Drop any pending at-speed barrier so it can't strand a later move. */
++			emcmotStatus->atspeed_next_feed = 0;
+ 	    break;
+ 
+ 	case EMCMOT_JOG_ABORT:
+@@ -1452,6 +1470,14 @@ void emcmotCommandHandler_locked(void *arg, long servo_period)
+                 }
+             }
+ 
++	    /* A probe is a feed-type move, so honor any pending at-speed
++	       barrier just like G1: wait for spindle.N.at-speed (spin-up after
++	       M3, or stop after M5) before the probe starts. */
++	    if (emcmotStatus->atspeed_next_feed) {
++				issue_atspeed = 1;
++				emcmotStatus->atspeed_next_feed = 0;
++	    }
++
+ 	    /* append it to the emcmotInternal->coord_tp */
+ 	    tpSetId(&emcmotInternal->coord_tp, emcmotCommand->id);
+ 	    if (-1 == tpAddLine(&emcmotInternal->coord_tp,
+@@ -1461,7 +1487,7 @@ void emcmotCommandHandler_locked(void *arg, long servo_period)
+ 				emcmotCommand->ini_maxvel,
+ 				emcmotCommand->acc,
+ 				emcmotStatus->enables_new,
+-				0,
++				issue_atspeed,
+ 				-1,
+ 				emcmotCommand->tag)) {
+ 		reportError(_("can't add probe move"));
+@@ -1656,6 +1682,10 @@ void emcmotCommandHandler_locked(void *arg, long servo_period)
+ 	        *(emcmot_hal_data->spindle[n].spindle_orient) = 0;
+ 	        emcmotStatus->spindle_status[n].orient_state = EMCMOT_ORIENT_NONE;
+         }
++        /* Optionally make the spindle stop an at-speed barrier: the next feed
++           move waits until at-speed reflects the stopped state. Safe when
++           unwired since at-speed defaults to 1 (see motion.c). */
++        emcmotStatus->atspeed_next_feed = emcmotCommand->wait_for_spindle_at_speed;
+ 	    break;
+ 
+ 	case EMCMOT_SPINDLE_ORIENT:
+diff --git a/src/emc/motion/motion.c b/src/emc/motion/motion.c
+index febe7f3ff3..49ab00db38 100644
+--- a/src/emc/motion/motion.c
++++ b/src/emc/motion/motion.c
+@@ -733,6 +733,8 @@ static int export_spindle(int num, spindle_hal_t * addr){
+     if ((retval = hal_pin_float_newf(HAL_IN, &(addr->spindle_revs), mot_comp_id, "spindle.%d.revs", num)) != 0) return retval;
+     if ((retval = hal_pin_float_newf(HAL_IN, &(addr->spindle_speed_in), mot_comp_id, "spindle.%d.speed-in", num)) != 0) return retval;
+     if ((retval = hal_pin_bit_newf(HAL_IN, &(addr->spindle_is_atspeed), mot_comp_id, "spindle.%d.at-speed", num)) != 0) return retval;
++    /* Default 1: an unwired at-speed pin must never block motion. Do not
++       change to 0 or machines without at-speed wired would idle forever. */
+     *(addr->spindle_is_atspeed) = 1;
+     /* restore saved message level */
+     rtapi_set_msg_level(msg);
+diff --git a/src/emc/nml_intf/canon.hh b/src/emc/nml_intf/canon.hh
+index b64cba4cfe..2fd352b2f6 100644
+--- a/src/emc/nml_intf/canon.hh
++++ b/src/emc/nml_intf/canon.hh
+@@ -542,7 +542,7 @@ This is usually given in rpm and refers to the rate of spindle
+ rotation. If the spindle is already turning and is at a different
+ speed, change to the speed given with this command. */
+ 
+-extern void STOP_SPINDLE_TURNING(int spindle);
++extern void STOP_SPINDLE_TURNING(int spindle, int wait_for_atspeed = 1);
+ 
+ /* Stop the spindle from turning. If the spindle is already stopped, this
+ command may be given, but it will have no effect. */
+diff --git a/src/emc/nml_intf/emc.cc b/src/emc/nml_intf/emc.cc
+index 5b7949a395..1cd276a1c7 100644
+--- a/src/emc/nml_intf/emc.cc
++++ b/src/emc/nml_intf/emc.cc
+@@ -1027,7 +1027,8 @@ void EMC_SPINDLE_OFF::update(CMS * cms)
+ {
+ 
+     EMC_SPINDLE_CMD_MSG::update(cms);
+-
++    cms->update(spindle);
++    cms->update(wait_for_spindle_at_speed);
+ }
+ 
+ /*
+diff --git a/src/emc/nml_intf/emc.hh b/src/emc/nml_intf/emc.hh
+index 2e311ffafd..238ccc3f14 100644
+--- a/src/emc/nml_intf/emc.hh
++++ b/src/emc/nml_intf/emc.hh
+@@ -491,8 +491,7 @@ extern int emcSpindleAbort(int spindle);
+ extern int emcSpindleSpeed(int spindle, double speed, double factor, double xoffset);
+ extern int emcSpindleOn(int spindle, double speed, double factor, double xoffset,int wait_for_atspeed = 1);
+ extern int emcSpindleOrient(int spindle, double orientation, int direction);
+-extern int emcSpindleWaitOrientComplete(double timout);
+-extern int emcSpindleOff(int spindle);
++extern int emcSpindleOff(int spindle, int wait_for_atspeed = 0);
+ extern int emcSpindleIncrease(int spindle);
+ extern int emcSpindleDecrease(int spindle);
+ extern int emcSpindleConstant(int spindle);
+diff --git a/src/emc/nml_intf/emc_nml.hh b/src/emc/nml_intf/emc_nml.hh
+index 4e41b6eb61..094ca5fa77 100644
+--- a/src/emc/nml_intf/emc_nml.hh
++++ b/src/emc/nml_intf/emc_nml.hh
+@@ -1829,14 +1829,17 @@ class EMC_SPINDLE_ON:public EMC_SPINDLE_CMD_MSG {
+ 
+ class EMC_SPINDLE_OFF:public EMC_SPINDLE_CMD_MSG {
+   public:
+-    EMC_SPINDLE_OFF():EMC_SPINDLE_CMD_MSG(EMC_SPINDLE_OFF_TYPE,
+-					  sizeof(EMC_SPINDLE_OFF)) {
+-    };
++    EMC_SPINDLE_OFF()
++      : EMC_SPINDLE_CMD_MSG(EMC_SPINDLE_OFF_TYPE, sizeof(EMC_SPINDLE_OFF)),
++        spindle(0),
++        wait_for_spindle_at_speed(0)
++    {};
+ 
+     // For internal NML/CMS use only.
+     void update(CMS * cms);
+ 
+     int spindle;    // the spindle to be turned off
++    int wait_for_spindle_at_speed; // wait for at-speed (spindle stopped) before next feed
+ };
+ 
+ class EMC_SPINDLE_INCREASE:public EMC_SPINDLE_CMD_MSG {
+diff --git a/src/emc/rs274ngc/gcodemodule.cc b/src/emc/rs274ngc/gcodemodule.cc
+index d2416b217e..1791a498f5 100644
+--- a/src/emc/rs274ngc/gcodemodule.cc
++++ b/src/emc/rs274ngc/gcodemodule.cc
+@@ -408,13 +408,13 @@ void STOP_CUTTER_RADIUS_COMPENSATION(int direction) {}
+ void START_SPEED_FEED_SYNCH() {}
+ void START_SPEED_FEED_SYNCH(int spindle, double sync, bool vel) {}
+ void STOP_SPEED_FEED_SYNCH() {}
+-void START_SPINDLE_COUNTERCLOCKWISE(int spindle, int wait_for_at_speed) {}
+-void START_SPINDLE_CLOCKWISE(int spindle, int wait_for_at_speed) {}
+-void SET_SPINDLE_MODE(int spindle, double) {}
+-void STOP_SPINDLE_TURNING(int spindle) {}
+-void SET_SPINDLE_SPEED(int spindle, double rpm) {}
+-void ORIENT_SPINDLE(int spindle, double d, int i) {}
+-void WAIT_SPINDLE_ORIENT_COMPLETE(int s, double timeout) {}
++void START_SPINDLE_COUNTERCLOCKWISE(int /*spindle*/, int /*wait_for_at_speed*/) {}
++void START_SPINDLE_CLOCKWISE(int /*spindle*/, int /*wait_for_at_speed*/) {}
++void SET_SPINDLE_MODE(int /*spindle*/, double) {}
++void STOP_SPINDLE_TURNING(int /*spindle*/, int /*wait_for_at_speed*/) {}
++void SET_SPINDLE_SPEED(int /*spindle*/, double /*rpm*/) {}
++void ORIENT_SPINDLE(int /*spindle*/, double /*d*/, int /*i*/) {}
++void WAIT_SPINDLE_ORIENT_COMPLETE(int /*s*/, double /*timeout*/) {}
+ void PROGRAM_STOP() {}
+ void PROGRAM_END() {}
+ void FINISH() {}
+diff --git a/src/emc/sai/saicanon.cc b/src/emc/sai/saicanon.cc
+index e12a4b0b38..219d2088f6 100644
+--- a/src/emc/sai/saicanon.cc
++++ b/src/emc/sai/saicanon.cc
+@@ -482,7 +482,7 @@ void SET_SPINDLE_SPEED(int spindle, double rpm)
+   _sai._spindle_speed[spindle] = rpm;
+ }
+ 
+-void STOP_SPINDLE_TURNING(int spindle)
++void STOP_SPINDLE_TURNING(int spindle, int /*wait_for_atspeed*/)
+ {
+   PRINT("STOP_SPINDLE_TURNING(%i)\n", spindle);
+   _sai._spindle_turning[spindle] = CANON_STOPPED;
+diff --git a/src/emc/task/emccanon.cc b/src/emc/task/emccanon.cc
+index 663e9b7eb1..ec34ae26e9 100644
+--- a/src/emc/task/emccanon.cc
++++ b/src/emc/task/emccanon.cc
+@@ -1942,12 +1942,13 @@ void SET_SPINDLE_SPEED(int s, double r)
+     interp_list.append(emc_spindle_speed_msg);
+ }
+ 
+-void STOP_SPINDLE_TURNING(int s)
++void STOP_SPINDLE_TURNING(int s, int wait_for_atspeed)
+ {
+     EMC_SPINDLE_OFF emc_spindle_off_msg;
+ 
+     flush_segments();
+     emc_spindle_off_msg.spindle = s;
++    emc_spindle_off_msg.wait_for_spindle_at_speed = wait_for_atspeed;
+     interp_list.append(emc_spindle_off_msg);
+     // Added by atp 6/1/18 not sure this is right. There is a problem that the _second_ S word starts the spindle without M3/M4
+     canon.spindle[s].dir = 0;
+diff --git a/src/emc/task/emctaskmain.cc b/src/emc/task/emctaskmain.cc
+index 7292a17202..e47767cc10 100644
+--- a/src/emc/task/emctaskmain.cc
++++ b/src/emc/task/emctaskmain.cc
+@@ -2008,8 +2008,8 @@ static int emcTaskIssueCommand(NMLmsg * cmd)
+ 	break;
+ 
+     case EMC_SPINDLE_OFF_TYPE:
+-    spindle_off_msg = (EMC_SPINDLE_OFF *) cmd;
+-	retval = emcSpindleOff(spindle_off_msg->spindle);
++    spindle_off_msg = reinterpret_cast<EMC_SPINDLE_OFF *>(cmd);
++	retval = emcSpindleOff(spindle_off_msg->spindle, spindle_off_msg->wait_for_spindle_at_speed);
+ 	break;
+ 
+     case EMC_SPINDLE_BRAKE_RELEASE_TYPE:
+diff --git a/src/emc/task/taskintf.cc b/src/emc/task/taskintf.cc
+index 96a041d1fe..6c0c34fb0f 100644
+--- a/src/emc/task/taskintf.cc
++++ b/src/emc/task/taskintf.cc
+@@ -1933,11 +1933,12 @@ int emcSpindleOn(int spindle, double speed, double css_factor, double offset, in
+     return usrmotWriteEmcmotCommand(&emcmotCommand);
+ }
+ 
+-int emcSpindleOff(int spindle)
++int emcSpindleOff(int spindle, int wait_for_at_speed)
+ {
+     emcmotCommand.command = EMCMOT_SPINDLE_OFF;
+     emcmotCommand.state = 0;
+     emcmotCommand.spindle = spindle;
++    emcmotCommand.wait_for_spindle_at_speed = wait_for_at_speed;
+     return usrmotWriteEmcmotCommand(&emcmotCommand);
+ }
+ 
+diff --git a/tests/interp/compile/use-rs274.cc b/tests/interp/compile/use-rs274.cc
+index 02c69c2011..68f6f398d2 100644
+--- a/tests/interp/compile/use-rs274.cc
++++ b/tests/interp/compile/use-rs274.cc
+@@ -130,7 +130,7 @@ void SPINDLE_RETRACT_TRAVERSE() {}
+ void START_SPINDLE_CLOCKWISE(int spindle, int dir) {}
+ void START_SPINDLE_COUNTERCLOCKWISE(int spindle, int dir) {}
+ void SET_SPINDLE_SPEED(int spindle, double r) {}
+-void STOP_SPINDLE_TURNING(int spindle) {}
++void STOP_SPINDLE_TURNING(int spindle, int wait_for_atspeed) {}
+ void SPINDLE_RETRACT() {}
+ void ORIENT_SPINDLE(int spindle, double orientation, int mode) {}
+ void WAIT_SPINDLE_ORIENT_COMPLETE(int spindle, double timeout) {}
diff --git a/pkgs/by-name/li/linuxcnc/fix-hardcoded-executable-paths.patch b/pkgs/by-name/li/linuxcnc/fix-hardcoded-executable-paths.patch
new file mode 100644
index 000000000000..fcf379919707
--- /dev/null
+++ b/pkgs/by-name/li/linuxcnc/fix-hardcoded-executable-paths.patch
@@ -0,0 +1,26 @@
+diff --git a/tcl/bin/genedit.tcl b/tcl/bin/genedit.tcl
+index 03eed07eb0..1dd7d26544 100755
+--- a/tcl/bin/genedit.tcl
++++ b/tcl/bin/genedit.tcl
+@@ -150,7 +150,7 @@ proc geneditStart {name {ifilename "untitled.txt"} {itypes { {"All files" *} {"T
+         $menubar add cascade -label [msgcat::mc "Scripts"] -menu $scriptmenu -underline 1
+         #replaced scriptdir
+ 	#set scriptdir tcl/scripts
+-        set files [exec /bin/ls $linuxcnc::TCL_SCRIPT_DIR]
++        set files [exec ls $linuxcnc::TCL_SCRIPT_DIR]
+ 	foreach file $files {
+     	    if {[string match *.ncw $file]} {
+         	set geneditfname [file rootname $file]
+diff --git a/tcl/tklinuxcnc.tcl b/tcl/tklinuxcnc.tcl
+index d35db33840..9030ca219e 100755
+--- a/tcl/tklinuxcnc.tcl
++++ b/tcl/tklinuxcnc.tcl
+@@ -797,7 +797,7 @@ set scriptsmenu [menu $menubar.scripts -tearoff 1]
+ $menubar add cascade -label [msgcat::mc "Scripts"] -menu $scriptsmenu -underline 1
+ 
+ if { $windows == 0 } {
+-    set files [exec /bin/ls $linuxcnc::TCL_SCRIPT_DIR]
++    set files [exec ls $linuxcnc::TCL_SCRIPT_DIR]
+     foreach file $files {
+ 	if {[string match *.tcl $file]} {
+ 	    set fname [file rootname $file]
diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
new file mode 100644
index 000000000000..077c4eb03afc
--- /dev/null
+++ b/pkgs/by-name/li/linuxcnc/package.nix
@@ -0,0 +1,395 @@
+{
+  lib,
+  stdenv,
+
+  fetchurl,
+  fetchFromGitHub,
+
+  autoreconfHook,
+  wrapGAppsHook3,
+
+  makeWrapper,
+
+  asciidoc,
+  bash,
+  pkg-config,
+  procps,
+  psmisc,
+  util-linux,
+
+  boost,
+  cairo,
+  espeak-classic,
+  glib,
+  gobject-introspection,
+  groff,
+  gst_all_1,
+  gtk2,
+  gtk3,
+  gtksourceview4,
+  hicolor-icon-theme,
+  intltool,
+  kmod,
+  libGLU,
+  libedit,
+  libepoxy,
+  libgpiod,
+  libmodbus,
+  libtirpc,
+  libtool,
+  libusb1,
+  libx11,
+  libxmu,
+  mesa-demos,
+  ncurses,
+  pango,
+  python313,
+  qt5,
+  readline,
+  sound-theme-freedesktop,
+  sysctl,
+  systemd,
+  tcl,
+  tcl8Packages,
+  tk,
+  which,
+
+  /*
+    Whether to compile the user-space implementation for use on Linux with PREEMPT_RT. See
+    https://linuxcnc.org/docs/html/code/building-linuxcnc.html#_building_for_run_in_place for more
+    details.
+  */
+  enableUspace ? true,
+
+  /*
+    LinuxCNC uses a couple of executable files with the setuid bit set to elevate privileges. It
+    itself checks if the setuid bit is set, and if it isn't, it degrades into POSIX non-realtime,
+    but it does so on the file in the Nix store (as opposed to `argv[0]` for example). Thus,
+    in order for POSIX realtime to work, this option puts symlinks in the derivation's $out
+    (i.e. `/nix/store/*-linuxcnc/bin/rtapi_app`) which point to the runtime wrapper dir
+    (`/run/wrappers/bin/`).
+
+    This makes LinuxCNC work as intended, but only, if the required setuid wrappers are installed.
+    Else, it won't work at all, as the symlinks point to non existent files. Thus the argument
+    defaults to `false`, but has to be overriden to `true` for the LinuxCNC NixOS module.
+  */
+  enableSetuidWrapperRedirection ? false,
+
+  /*
+    Enable the cool QT GUIs such as DragonQT. However, this implicates the use of an old
+    `ps.pyqtwebengine` which in term implicates the use of a CVE riddled `qtwebengine`.
+  */
+  enableQt ? false,
+
+  /*
+    Enable components (such as ClassicLadder) whose GUI depends on GTK-2. With the current
+    deprecation of GTK-2, alternative components may be preferred.
+  */
+  enableGtk2 ? false,
+}:
+
+let
+  pythonEnv = (
+    python313.withPackages (
+      ps:
+      with ps;
+      [
+        boost
+        gst-python
+        numpy
+        opencv4
+        pillow
+        pycairo
+        pygobject3
+        pyopengl
+        tkinter
+        yapps
+      ]
+      ++ lib.lists.optionals enableQt [
+        poppler-qt5
+        pyqt5
+        pyqtwebengine
+        qscintilla
+      ]
+    )
+  );
+  boost_python = (
+    boost.override {
+      enablePython = true;
+      python = pythonEnv.python;
+    }
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linuxcnc";
+  version = "2.9.10";
+
+  src = fetchFromGitHub {
+    owner = "LinuxCNC";
+    repo = "linuxcnc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q/tuSBJ14bCTax2mnq3R/1gSTKgb6jBpNVbf5oPPy0E=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    wrapGAppsHook3
+
+    makeWrapper
+
+    asciidoc # required even without `--enable-build-documentation` for the man pages
+    gobject-introspection
+    groff
+    intltool
+    pkg-config
+    procps
+    psmisc
+    pythonEnv
+    util-linux
+    which
+  ]
+  ++ lib.lists.optionals enableQt [
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    bash
+    boost_python
+    cairo
+    espeak-classic
+    glib
+    gobject-introspection
+    gst_all_1.gst-plugins-base # for the Gstreamer playbin factory
+    gst_all_1.gstreamer
+    gtk3
+    gtksourceview4
+    hicolor-icon-theme
+    intltool
+    kmod
+    libGLU
+    libedit
+    libepoxy
+    libgpiod
+    libmodbus
+    libtirpc
+    libtool
+    libusb1
+    libxmu
+    mesa-demos
+    ncurses
+    pango
+    psmisc
+    python313 # something pulls in `python3`, causing conflict with the deliberately chosen python version linking python versions with minor version mismatch
+    pythonEnv
+    readline
+    sysctl
+    systemd
+    tcl
+    tcl8Packages.blt
+    tcl8Packages.bwidget
+    tcl8Packages.tclx
+    tk
+    util-linux
+  ]
+  ++ lib.lists.optionals enableGtk2 [
+    gtk2
+  ]
+  ++ lib.lists.optionals enableQt [
+    qt5.qtbase
+  ];
+
+  # cd into ./src here instead of setting sourceRoot as the build process uses the original sourceRoot
+  preAutoreconf = ''
+    cd ./src
+  '';
+
+  patches = [
+    ./fix-hardcoded-executable-paths.patch
+
+    # TODO remove on the next release after 2.9
+    # Make LinuxCNC wait until spindle is at-speed also when the speed was set to 0 via `M5`.
+    # See https://github.com/LinuxCNC/linuxcnc/pull/4160 for context.
+    ./backport-pr4160-to-2.9.8.patch
+
+    # TODO remove on the next release after 2.9
+    # Fixes `image-to-gcode.py` in lieu of modern numpy and tk
+    (fetchurl {
+      url = "https://github.com/LinuxCNC/linuxcnc/pull/4021.patch";
+      hash = "sha256-eHh2AnpojMspmZOahg7Cp4VWUTz0kiHntliIXL2Rlnw=";
+    })
+  ];
+
+  postPatch =
+    # generic helper function to find and substitute strings
+    # $1 is the search string, $2 its substitution
+    ''
+      findAndSubstitute(){
+        grep --files-with-matches --null --binary-files=without-match --recursive -- "$1" . |
+          while IFS= read -r -d "" FILE
+          do
+            substituteInPlace "$FILE" --replace-fail "$1" "$2"
+          done
+      }
+    ''
+    # fix all xdg sound paths
+    + ''
+      findAndSubstitute /usr/share/sounds/freedesktop/ \
+        ${sound-theme-freedesktop}/share/sounds/freedesktop/
+    ''
+    # fix all share/linuxcnc paths in the scripts
+    + ''
+      findAndSubstitute /usr/share/linuxcnc "$out/share/linuxcnc"
+    '';
+
+  postAutoreconf = ''
+    substituteInPlace emc/usr_intf/pncconf/private_data.py \
+      --replace-fail '/usr/share/themes' '${gtk3}/share/themes' \
+      --replace-fail 'self.FIRMDIR = "/lib/firmware/hm2/"' \
+      'self.FIRMDIR = os.environ.get("HM2_FIRMWARE_DIR", "${placeholder "out"}/firmware/hm2")'
+
+    substituteInPlace hal/drivers/mesa-hostmot2/hm2_eth.c \
+      --replace-fail '/sbin/iptables' '/run/current-system/sw/bin/iptables' \
+      --replace-fail '/sbin/sysctl' '${sysctl}/bin/sysctl'
+
+    substituteInPlace hal/drivers/mesa-hostmot2/hm2_rpspi.c \
+      --replace-fail '/sbin/modprobe' '${kmod}/bin/modprobe' \
+      --replace-fail '/sbin/rmmod' '${kmod}/bin/rmmod'
+
+    substituteInPlace module_helper/module_helper.c \
+      --replace-fail '/sbin/insmod' '${kmod}/bin/insmod' \
+      --replace-fail '/sbin/rmmod' '${kmod}/bin/rmmod'
+  '';
+
+  configureFlags = [
+    "--enable-build-documentation"
+    "--exec-prefix=${placeholder "out"}"
+    "--with-boost-libdir=${boost_python}/lib"
+    "--with-boost-python=boost_python3"
+    "--with-locale-dir=$(out)/locale"
+    "--with-tclConfig=${tcl}/lib/tclConfig.sh"
+    "--with-tkConfig=${tk}/lib/tkConfig.sh"
+  ]
+  ++ lib.optional (!enableGtk2) "--disable-gtk2"
+  ++ lib.optional enableUspace "--with-realtime=uspace";
+
+  __structuredAttrs = true;
+  hardeningDisable = [ "all" ];
+  enableParalellBuilding = true;
+
+  installTargets = "install install-menu";
+
+  preInstall = ''
+    # Stop the Makefile attempting to set ownship+perms, it fails anyhow due to lack of root
+    sed -i -e 's/chown.*//' -e 's/-o root//g' -e 's/-m [0-9]\+//g' Makefile
+  '';
+
+  installFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "SITEPY=${placeholder "out"}/${pythonEnv.sitePackages}"
+  ];
+
+  # for some installabales, the `--prefix` configure flag and `DESTDIR` makeflag are concatenated.
+  postInstall = ''
+    cp --archive --link --update=none-fail -- "$out$out/"* "$out/"
+    rm --recursive -- "$out/${builtins.storeDir}"
+  '';
+
+  dontCheckForBrokenSymlinks = true;
+
+  # For full POSIX realt-time support, these executables need to be renamed to ${filename}-nosetuid.
+  # They then will become target programs for setuid wrappers.
+  setuidApps = [
+    "rtapi_app"
+    "linuxcnc_module_helper"
+  ]
+  ++ lib.lists.optionals (!enableUspace) [
+    "pci_read"
+    "pci_write"
+  ];
+
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
+  preFixup =
+    let
+      inherit (lib.strings) concatMapStringsSep escapeShellArgs optionalString;
+
+      ldLibraryPath = lib.makeLibraryPath [ libx11 ];
+      path = lib.makeBinPath [
+        (placeholder "out")
+        espeak-classic
+        mesa-demos
+        pythonEnv # for pyrcc5
+        tk
+      ];
+      pythonPath = "${pythonEnv}/${pythonEnv.sitePackages}:$out/${pythonEnv.sitePackages}";
+      tclLibPath = lib.strings.concatStringsSep " " [
+        ((placeholder "out") + "/lib/tcltk")
+        (tcl8Packages.tk + "/lib/" + tcl8Packages.tk.libPrefix)
+        (tcl8Packages.bwidget + "/lib/" + tcl8Packages.bwidget.pname + tcl8Packages.bwidget.version)
+        (
+          tcl8Packages.tclx
+          + "/lib/"
+          + tcl8Packages.tclx.pname
+          + (lib.versions.majorMinor tcl8Packages.tclx.version)
+        )
+        (
+          tcl8Packages.blt
+          + "/lib/"
+          + tcl8Packages.blt.pname
+          + (lib.versions.majorMinor tcl8Packages.blt.version)
+        )
+      ];
+    in
+    # wrapp all but the setuid-apps
+    # TODO remove EMC2_HOME var, it will be deprecated
+    ''
+      echo "${tclLibPath}"
+      find "$out/bin" -type f ! \( ${
+        concatMapStringsSep " -o " (f: "-name " + f) finalAttrs.setuidApps
+      } \) -print0 |
+        while IFS= read -r -d "" EXECUTABLE
+        do
+          wrapProgram "$EXECUTABLE" \
+            --prefix LD_LIBRARY_PATH : ${ldLibraryPath} \
+            --prefix PATH : ${path} \
+            --prefix PYTHONPATH : "${pythonPath}" \
+            --prefix TCLLIBPATH ' ' "${tclLibPath}" \
+            --set EMC2_HOME "$out" \
+            --set LINUXCNC_HOME "$out" \
+            "''${gappsWrapperArgs[@]}" ${optionalString enableQt ''"''${qtWrapperArgs[@]}"''}
+        done
+    ''
+    # rename the setuid-apps
+    + lib.strings.optionalString enableSetuidWrapperRedirection ''
+      pushd -- "$out/bin/"
+      for executable in ${escapeShellArgs finalAttrs.setuidApps}
+      do
+        mv -- "$executable" "$executable-nosetuid"
+        ln -s "/run/wrappers/bin/$executable" ./
+      done
+      popd
+    ''
+    # fix desktop item
+    + ''
+      mv -- "$out/usr/share/applications" "$out/share"
+      mkdir -p -- "$out/share/icons"
+      ln -rs "$out/share/linuxcnc/linuxcncicon.png" "$out/share/icons/"
+    '';
+
+  passthru = {
+    inherit pythonEnv;
+    inherit (finalAttrs) setuidApps;
+  };
+
+  meta = {
+    mainProgram = "linuxcnc";
+    homepage = "https://linuxcnc.org/";
+    license = lib.licenses.gpl2Only // {
+      # There is a conflict, as LinuxCNC (itself GPL-2) links with the GPL-3 or later `readline`.
+      redistributable = false;
+    };
+    platforms = lib.platforms.linux;
+  };
+})
