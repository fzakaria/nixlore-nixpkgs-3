From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] irati: init at git-2018-04-23
Date: Sun, 29 Apr 2018 23:01:43 +0000
Message-ID: <39691.patch.c6c7fb8940ea@nixpkgs.nixlore.dev>
In-Reply-To: <39691@nixpkgs.nixlore.dev>
References: <39691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39691/commits/c6c7fb8940ea705e949a2c186f0473296397b7d2
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/irati/default.nix      | 72 +++++++++++++++++++
 pkgs/os-specific/linux/irati/module.nix       | 28 ++++++++
 pkgs/os-specific/linux/irati/srcs.nix         | 28 ++++++++
 .../linux/irati/timer-list-linux-4.15.patch   | 70 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 5 files changed, 204 insertions(+)
 create mode 100644 pkgs/os-specific/linux/irati/default.nix
 create mode 100644 pkgs/os-specific/linux/irati/module.nix
 create mode 100644 pkgs/os-specific/linux/irati/srcs.nix
 create mode 100644 pkgs/os-specific/linux/irati/timer-list-linux-4.15.patch

diff --git a/pkgs/os-specific/linux/irati/default.nix b/pkgs/os-specific/linux/irati/default.nix
new file mode 100644
index 000000000000..3d329a0d2cdb
--- /dev/null
+++ b/pkgs/os-specific/linux/irati/default.nix
@@ -0,0 +1,72 @@
+{ stdenv, fetchFromGitHub, libssl, zlib, protobuf, pkgconfig
+, python3, kmod
+, autoconf, automake, libtool }:
+
+with (import ./srcs.nix { inherit stdenv fetchFromGitHub; });
+
+rec {
+  librina = stdenv.mkDerivation {
+    name = "librina-${version}";
+    inherit src version prePatch meta;
+
+    buildInputs = [
+      libssl zlib protobuf pkgconfig
+      autoconf automake libtool # for the preConfigure phase
+    ];
+
+    configurePhase = ''
+      sed -i 's=make clean install=exit 0=' configure
+      sed -i 's=.*Starting rinad.*=exit 0=' configure
+
+      # Generate the main Makefile
+      ./configure --prefix $out --kernbuilddir .
+    '';
+
+    buildPhase = ''
+      cd build/librina
+      make clean install
+    '';
+  };
+
+  rinad = stdenv.mkDerivation {
+    name = "rinad-${version}";
+    inherit src version prePatch meta;
+    postPatch = ''
+      sed -i 's|execlp("modprobe"|execlp("${kmod}/bin/modprobe"|g' rinad/src/ipcm/ipcm.cc
+    '';
+
+    outputs = [ "bin" "lib" "dev" "out" ];
+
+    buildInputs = [
+      librina
+      libssl zlib protobuf pkgconfig
+      autoconf automake libtool # for the preConfigure phase
+    ];
+
+    preConfigure = ''
+      cd rinad
+      ./bootstrap
+    '';
+    configureFlags = [ "--disable-java-bindings" ];
+  };
+
+  rina-tools = stdenv.mkDerivation {
+    name = "rina-tools-${version}";
+    inherit src version prePatch meta;
+
+    buildInputs = [
+      librina rinad
+      libssl zlib protobuf pkgconfig
+      autoconf automake libtool # for the preConfigure phase
+      python3  # for irati-ctl
+    ];
+
+    # code won't build with -Werror=maybe-uninitialized
+    NIX_CFLAGS_COMPILE = "-w";
+
+    preConfigure = ''
+      cd rina-tools
+      ./bootstrap
+    '';
+  };
+}
diff --git a/pkgs/os-specific/linux/irati/module.nix b/pkgs/os-specific/linux/irati/module.nix
new file mode 100644
index 000000000000..2feaae568b57
--- /dev/null
+++ b/pkgs/os-specific/linux/irati/module.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, kernel }:
+
+with (import ./srcs.nix { inherit stdenv fetchFromGitHub; });
+
+stdenv.mkDerivation {
+  name = "irati-${version}-${kernel.version}";
+  inherit version src prePatch meta;
+
+  # https://lkml.org/lkml/2017/11/25/90
+  patches = [ ./timer-list-linux-4.15.patch ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  hardeningDisable = [ "pic" ];
+
+  # Define flag for newer kernels, ignore the gcc warnings in this module.
+  NIX_CFLAGS_COMPILE = with stdenv.lib; "${optionalString (versionOlder "4.15" kernel.version) "-DHAVE_KERNEL_TIMER_FUNCTION_TIMER_LIST=1"} -w";
+
+  configurePhase = ''
+    echo "Creating symbolic links within librina folder"
+    (cd librina/src && ln -sf ../../common/ker-numtables.c ker-numtables.c && ln -sf ../../common/serdes-utils.c serdes-utils.c)
+    (cd librina/src && mkdir irati && cd irati && ln -sf ../../../include/irati/kucommon.h kucommon.h && ln -sf ../../../include/irati/kernel-msg.h kernel-msg.h && ln -sf ../../../include/irati/serdes-utils.h serdes-utils.h)
+
+    cd kernel
+    ./configure --kernbuilddir ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build
+    ln -s ../include/irati .
+  '';
+}
diff --git a/pkgs/os-specific/linux/irati/srcs.nix b/pkgs/os-specific/linux/irati/srcs.nix
new file mode 100644
index 000000000000..a7c067fbc26c
--- /dev/null
+++ b/pkgs/os-specific/linux/irati/srcs.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub }:
+rec {
+  version = "git-2018-04-23";
+
+  src = fetchFromGitHub {
+    owner = "IRATI";
+    repo = "stack";
+    rev = "4a5ba0df45d877cea4a82d8b3ed6c526c0f25d98";
+    sha256 = "1jgf6fybdbk0xhy9kbgiv5mjpjpd8bdmc316i6mybmrl34x736bn";
+  };
+
+  prePatch = ''
+    sed -i '/MAKEFLAGS=/d' Makefile.in
+    sed -i 's|/bin/bash|${stdenv.shell}|g' configure kernel/configure
+    sed -i '/AC_MSG_ERROR.*git/d' librina/configure.ac rina-tools/configure.ac rinad/configure.ac
+    sed -i 's|-liporina|libiporina.la|g' rina-tools/src/rlite/Makefile.am
+    sed -i "s|INSTALL_PREFIX=.*|INSTALL_PREFIX=\"$out\"|" kernel/configure
+    sed -i 's|/var/run|/run|g' rina-tools/src/irati-ctl
+  '';
+
+  meta = with stdenv.lib; {
+    description = "RINA implementation for Linux";
+    homepage = https://github.com/IRATI/stack;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ rvl ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/irati/timer-list-linux-4.15.patch b/pkgs/os-specific/linux/irati/timer-list-linux-4.15.patch
new file mode 100644
index 000000000000..b644ff1c9db8
--- /dev/null
+++ b/pkgs/os-specific/linux/irati/timer-list-linux-4.15.patch
@@ -0,0 +1,70 @@
+diff --git a/kernel/rds/rtimer.c b/kernel/rds/rtimer.c
+index 9bd729a25..8342c25d6 100644
+--- a/kernel/rds/rtimer.c
++++ b/kernel/rds/rtimer.c
+@@ -53,7 +53,11 @@ static struct rtimer * rtimer_create_gfp(gfp_t   flags,
+         tmp->function = function;
+         tmp->data     = data;
+ 
++#ifdef HAVE_KERNEL_TIMER_FUNCTION_TIMER_LIST
++	timer_setup(&tmp->tl, NULL, 0);
++#else
+         init_timer(&tmp->tl);
++#endif
+ 
+         LOG_DBG("Timer %pK created", tmp);
+ 
+@@ -93,7 +97,9 @@ static int __rtimer_start(struct rtimer * timer,
+ 
+         /* FIXME: Crappy, rearrange */
+         timer->tl.function = (void (*)(unsigned long)) timer->function;
++#ifndef HAVE_KERNEL_TIMER_FUNCTION_TIMER_LIST
+         timer->tl.data     = (unsigned long)           timer->data;
++#endif
+         timer->tl.expires  = jiffies + (millisecs * HZ) / 1000;
+ 
+         status = mod_timer(&timer->tl, timer->tl.expires);
+@@ -104,7 +110,9 @@ static int __rtimer_start(struct rtimer * timer,
+                 status ? "active" : "inactive",
+                 timer,
+                 (void *) timer->tl.function,
++#ifndef HAVE_KERNEL_TIMER_FUNCTION_TIMER_LIST
+                 (void *) timer->tl.data,
++#endif
+                 timer->tl.expires,
+                 millisecs);
+ 
+diff --git a/kernel/vmpi/vmpi-guest-impl-xen.c b/kernel/vmpi/vmpi-guest-impl-xen.c
+index b57eff4e8..32f4975e0 100644
+--- a/kernel/vmpi/vmpi-guest-impl-xen.c
++++ b/kernel/vmpi/vmpi-guest-impl-xen.c
+@@ -668,9 +668,13 @@ static struct vmpi_impl_info *xenmpi_create_dev(struct xenbus_device *dev)
+ 	np->rx_min_target = RX_DFL_MIN_TARGET;
+ 	np->rx_max_target = RX_MAX_TARGET;
+ 
++#ifdef HAVE_KERNEL_TIMER_FUNCTION_TIMER_LIST
++	timer_setup(&np->rx_refill_timer, rx_refill_timeout, 0);
++#else
+ 	init_timer(&np->rx_refill_timer);
+ 	np->rx_refill_timer.data = (unsigned long)np;
+ 	np->rx_refill_timer.function = rx_refill_timeout;
++#endif
+ 
+ 	/* Initialise tx_bufs as a free chain containing every entry. */
+ 	np->tx_buf_freelist = 0;
+diff --git a/kernel/vmpi/xen-mpi-back-interface.c b/kernel/vmpi/xen-mpi-back-interface.c
+index d29cc31e7..1e846968a 100644
+--- a/kernel/vmpi/xen-mpi-back-interface.c
++++ b/kernel/vmpi/xen-mpi-back-interface.c
+@@ -184,7 +184,11 @@ struct vmpi_impl_info *xenmpi_alloc(struct device *parent, domid_t domid)
+ 
+ 	vif->credit_bytes = vif->remaining_credit = ~0UL;
+ 	vif->credit_usec  = 0UL;
++#ifdef HAVE_KERNEL_TIMER_FUNCTION_TIMER_LIST
++	timer_setup(&vif->credit_timeout, NULL, 0);
++#else
+ 	init_timer(&vif->credit_timeout);
++#endif
+ 	vif->credit_window_start = get_jiffies_64();
+ 
+         vmpi_queue_init(&vif->tx_queue, 0, VMPI_BUF_SIZE);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6759098dfaa..8b768d7e84d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13637,6 +13637,8 @@ with pkgs;
 
     facetimehd = callPackage ../os-specific/linux/facetimehd { };
 
+    irati = callPackage ../os-specific/linux/irati/module.nix { };
+
     jool = callPackage ../os-specific/linux/jool { };
 
     mba6x_bl = callPackage ../os-specific/linux/mba6x_bl { };
@@ -16440,6 +16442,10 @@ with pkgs;
 
   iptraf-ng = callPackage ../applications/networking/iptraf-ng { };
 
+  irati = callPackage ../os-specific/linux/irati {
+    libssl = openssl;
+  };
+
   irssi = callPackage ../applications/networking/irc/irssi { };
 
   irssi_fish = callPackage ../applications/networking/irc/irssi/fish { };
