From: "ymeister" <47071325+ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add alsaequal package
Date: Sat, 07 Mar 2020 16:22:33 +0000
Message-ID: <81989.patch.d1fde12a68b1@nixpkgs.nixlore.dev>
In-Reply-To: <81989@nixpkgs.nixlore.dev>
References: <81989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81989/commits/d1fde12a68b1e73cd10cc4346ba01a6181ba8230
X-GitHub-Login: ymeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/alsaequal/caps_9.x.patch    | 21 ++++++
 pkgs/tools/audio/alsaequal/default.nix       | 71 ++++++++++++++++++++
 pkgs/tools/audio/alsaequal/false_error.patch | 13 ++++
 pkgs/tools/audio/alsaequal/makefile.patch    | 13 ++++
 4 files changed, 118 insertions(+)
 create mode 100644 pkgs/tools/audio/alsaequal/caps_9.x.patch
 create mode 100644 pkgs/tools/audio/alsaequal/false_error.patch
 create mode 100644 pkgs/tools/audio/alsaequal/makefile.patch

diff --git a/pkgs/tools/audio/alsaequal/caps_9.x.patch b/pkgs/tools/audio/alsaequal/caps_9.x.patch
new file mode 100644
index 000000000000..282e04049747
--- /dev/null
+++ b/pkgs/tools/audio/alsaequal/caps_9.x.patch
@@ -0,0 +1,21 @@
+--- ./ctl_equal.c
++++ ./ctl_equal.c
+@@ -167,7 +167,7 @@
+ 	snd_ctl_equal_t *equal;
+ 	const char *controls = ".alsaequal.bin";
+ 	const char *library = "/usr/lib/ladspa/caps.so";
+-	const char *module = "Eq";
++	const char *module = "Eq10";
+ 	long channels = 2;
+ 	const char *sufix = " Playback Volume";
+ 	int err, i, index;
+--- ./pcm_equal.c
++++ ./pcm_equal.c
+@@ -151,7 +151,7 @@
+ 	snd_config_t *sconf = NULL;
+ 	const char *controls = ".alsaequal.bin";
+ 	const char *library = "/usr/lib/ladspa/caps.so";
+-	const char *module = "Eq";
++	const char *module = "Eq10";
+ 	long channels = 2;
+ 	int err;
diff --git a/pkgs/tools/audio/alsaequal/default.nix b/pkgs/tools/audio/alsaequal/default.nix
index 8b137891791f..daa401975669 100644
--- a/pkgs/tools/audio/alsaequal/default.nix
+++ b/pkgs/tools/audio/alsaequal/default.nix
@@ -1 +1,72 @@
+{ stdenv, fetchurl
+, alsaLib, caps
+}:
 
+stdenv.mkDerivation {
+  name = "alsaequal";
+
+  src = fetchurl {
+    url = "https://thedigitalmachine.net/tools/alsaequal-0.6.tar.bz2";
+    sha256 = "1w3g9q5z3nrn3mwdhaq6zsg0jila8d102dgwgrhj9vfx58apsvli";
+  };
+
+  buildInputs = [ alsaLib ];
+
+  makeFlags = [ "PREFIX=$(out)" "DESTDIR=$(out)" ];
+
+  patches = [ ./makefile.patch ./false_error.patch ./caps_9.x.patch ];
+
+  postPatch = ''
+    sed -i 's#/usr/lib/ladspa/caps\.so#${caps}/lib/ladspa/caps\.so#g' ctl_equal.c pcm_equal.c
+  '';
+
+  preInstall = ''
+    mkdir -p $out/lib/alsa-lib
+  '';
+
+  postInstall = ''
+    cat << EOF >> "$out/asoundrc"
+    ctl_type.equal {
+      lib "$out/lib/alsa-lib/libasound_module_ctl_equal.so"
+    }
+    pcm_type.equal {
+      lib "$out/lib/alsa-lib/libasound_module_pcm_equal.so"
+    }
+
+    ctl.equal {
+        type equal;
+    }
+
+    pcm.plugequal {
+        type equal;
+        # Modify the line below if you do not
+        # want to use sound card 0.
+        #slave.pcm "plughw:0,0";
+        # by default we want to play from more sources at time:
+        slave.pcm "plug:dmix";
+    }
+
+    # pcm.equal {
+    # If you do not want the equalizer to be your
+    # default soundcard comment the following
+    # line and uncomment the above line. (You can
+    # choose it as the output device by addressing
+    # it with specific apps,eg mpg123 -a equal 06.Back_In_Black.mp3)
+    pcm.!default {
+        type plug;
+        slave.pcm plugequal;
+    }
+    EOF
+
+    mkdir -p "$out/bin"
+    cat << EOF >> "$out/bin/alsaequal"
+    #!/bin/sh
+
+    [ ! -e "\$HOME/.config/alsaequal" ] && mkdir "\$HOME/.config/alsaequal"
+    [ ! -e "\$HOME/.config/alsaequal/.asoundrc" ] && cp "$out/asoundrc" "\$HOME/.config/alsaequal/.asoundrc"
+
+    HOME="\$HOME/.config/alsaequal" alsamixer -D equal "\$@"
+    EOF
+    chmod 755 "$out/bin/alsaequal"
+  '';
+}
diff --git a/pkgs/tools/audio/alsaequal/false_error.patch b/pkgs/tools/audio/alsaequal/false_error.patch
new file mode 100644
index 000000000000..1690dc8fb7f8
--- /dev/null
+++ b/pkgs/tools/audio/alsaequal/false_error.patch
@@ -0,0 +1,13 @@
+--- ./ctl_eqaul.c
++++ ./ctl_equal.c
+@@ -263,8 +263,8 @@
+ 	for(i = 0; i < equal->num_input_controls; i++) {
+ 		if(equal->control_data->control[i].type == LADSPA_CNTRL_INPUT) {
+ 			index = equal->control_data->control[i].index;
+-			if(equal->klass->PortDescriptors[index] !=
+-					(LADSPA_PORT_INPUT | LADSPA_PORT_CONTROL)) {
++			if(equal->klass->PortDescriptors[index] &
++					(LADSPA_PORT_INPUT | LADSPA_PORT_CONTROL) == 0) {
+ 				SNDERR("Problem with control file %s, %d.", controls, index);
+ 				return -1;
+ 			}
diff --git a/pkgs/tools/audio/alsaequal/makefile.patch b/pkgs/tools/audio/alsaequal/makefile.patch
new file mode 100644
index 000000000000..ee8aa170d60b
--- /dev/null
+++ b/pkgs/tools/audio/alsaequal/makefile.patch
@@ -0,0 +1,13 @@
+--- ./Makefile
++++ ./Makefile
+@@ -45,8 +45,8 @@
+
+ install: all
+ 	@echo Installing...
+-	$(Q)install -m 644 $(SND_PCM_BIN) ${DESTDIR}/usr/lib/alsa-lib/
+-	$(Q)install -m 644 $(SND_CTL_BIN) ${DESTDIR}/usr/lib/alsa-lib/
++	$(Q)install -m 755 $(SND_PCM_BIN) ${DESTDIR}/lib/alsa-lib/
++	$(Q)install -m 755 $(SND_CTL_BIN) ${DESTDIR}/lib/alsa-lib/
+
+ uninstall:
+ 	@echo Un-installing...
