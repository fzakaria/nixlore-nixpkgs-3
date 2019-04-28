From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] kernelshark: install documentation
Date: Sun, 28 Apr 2019 11:02:07 +0000
Message-ID: <60367.patch.585de35cd6db@nixpkgs.nixlore.dev>
In-Reply-To: <60367@nixpkgs.nixlore.dev>
References: <60367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60367/commits/585de35cd6db1123b547c792a1c7d509d6657edb
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/trace-cmd/fix-Makefiles.patch           | 15 ++++++++++-----
 pkgs/os-specific/linux/trace-cmd/kernelshark.nix  | 12 +++++++++++-
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/trace-cmd/fix-Makefiles.patch b/pkgs/os-specific/linux/trace-cmd/fix-Makefiles.patch
index 218460eddb3b..0bf9f501ca39 100644
--- a/pkgs/os-specific/linux/trace-cmd/fix-Makefiles.patch
+++ b/pkgs/os-specific/linux/trace-cmd/fix-Makefiles.patch
@@ -1,20 +1,22 @@
 diff --git a/Documentation/Makefile b/Documentation/Makefile
-index 21e42fd..b74c912 100644
+index 21e42fd..826361d 100644
 --- a/Documentation/Makefile
 +++ b/Documentation/Makefile
-@@ -108,7 +108,9 @@ $(IMGS_INSTALL): %.png.install : %.png force
+@@ -108,7 +108,11 @@ $(IMGS_INSTALL): %.png.install : %.png force
  
  GUI_INSTALL = $(HTML_INSTALL) $(IMGS_INSTALL)
  
 -install: $(MAN1_INSTALL) $(MAN5_INSTALL) $(GUI_INSTALL)
 +install_man: $(MAN1_INSTALL) $(MAN5_INSTALL)
 +
-+install: install_man $(GUI_INSTALL)
++install_gui: $(GUI_INSTALL)
++
++install: install_man install_gui
  
  clean:
  	(cd $(obj); \
 diff --git a/Makefile b/Makefile
-index 3e63e9e..65743c6 100644
+index 3e63e9e..146fe88 100644
 --- a/Makefile
 +++ b/Makefile
 @@ -292,7 +292,7 @@ libtraceevent.a: $(LIBTRACEEVENT_STATIC)
@@ -35,12 +37,15 @@ index 3e63e9e..65743c6 100644
  	$(Q)$(call do_install,$(src)/include/traceevent/event-parse.h,$(includedir_SQ)/traceevent)
  	$(Q)$(call do_install,$(src)/include/traceevent/trace-seq.h,$(includedir_SQ)/traceevent)
  	$(Q)$(call do_install,$(src)/include/trace-cmd/trace-cmd.h,$(includedir_SQ))
-@@ -359,6 +361,9 @@ doc:
+@@ -359,6 +361,12 @@ doc:
  doc_clean:
  	$(MAKE) -C $(src)/Documentation clean
  
 +install_man:
 +	$(MAKE) -C $(src)/Documentation install_man
++
++install_gui_docs:
++	$(MAKE) -C $(src)/Documentation install_gui
 +
  install_doc:
  	$(MAKE) -C $(src)/Documentation install
diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
index 96e237fc4598..2ca6eff2608e 100644
--- a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
+++ b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
@@ -8,7 +8,11 @@ in mkDerivation rec {
 
   src = fetchgit srcSpec;
 
-  sourceRoot = "trace-cmd-${shortRev}/kernel-shark";
+  patches = [ ./fix-Makefiles.patch ];
+
+  outputs = [ "out" "doc" ];
+
+  preConfigure = "pushd kernel-shark";
 
   nativeBuildInputs = [ cmake doxygen graphviz ];
 
@@ -22,6 +26,12 @@ in mkDerivation rec {
     "-DTRACEEVENT_LIBRARY=${trace-cmd.lib}/lib/libtraceevent.a"
   ];
 
+  preInstall = ''
+    popd
+    make install_gui_docs prefix=$doc
+    pushd kernel-shark/build
+  '';
+
   meta = with stdenv.lib; {
     description = "GUI for trace-cmd which is an interface for the Linux kernel ftrace subsystem";
     homepage    = http://kernelshark.org/;
