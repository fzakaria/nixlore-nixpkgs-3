From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugtrain: init at 0.4.1
Date: Fri, 04 Jan 2019 15:26:56 +0000
Message-ID: <53407.patch.26215eb19726@nixpkgs.nixlore.dev>
In-Reply-To: <53407@nixpkgs.nixlore.dev>
References: <53407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53407/commits/26215eb19726dd3768d7b74ac11f57b85f16fc18
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/ugtrain/default.nix            | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/tools/misc/ugtrain/default.nix

diff --git a/pkgs/development/tools/misc/ugtrain/default.nix b/pkgs/development/tools/misc/ugtrain/default.nix
new file mode 100644
index 000000000000..98abeed3f5af
--- /dev/null
+++ b/pkgs/development/tools/misc/ugtrain/default.nix
@@ -0,0 +1,61 @@
+{ stdenv, fetchFromGitHub
+, autoreconfHook, pkgconfig
+, glib, enableGlib ? true
+, stdenv_32bit, enableMultiLib ? false # probably you should install pkgsi686Linux.ugtrain instead of setting this true
+}@args:
+
+let
+  inherit (stdenv.lib) optional;
+  stdenv = if enableMultiLib then stdenv_32bit else args.stdenv;
+  version = "0.4.1";
+in
+
+stdenv.mkDerivation {
+
+  name = "ugtrain-${version}";
+
+  src = fetchFromGitHub {
+    owner = "ugtrain";
+    repo = "ugtrain";
+    rev = "v${version}";
+    sha256 = "0pw9lm8y83mda7x39874ax2147818h1wcibi83pd2x4rp1hjbkkn";
+  };
+
+  buildInputs = [
+    autoreconfHook
+    pkgconfig
+  ] ++ optional enableGlib glib;
+
+  configureFlags = optional enableGlib     "--enable-glib"
+                ++ optional enableMultiLib "--enable-multilib";
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "The ugtrain (say You-Gee-train) is an advanced free and universal game trainer for the command line";
+    longDescription = ''
+      It is a research project and a tool for advanced users who want latest
+      and really working Linux game cheating methods at the cost of no GUI and
+      limited usability.
+
+      The **dynamic memory support** sets ugtrain apart. An integrated
+      preloader, a memory discovery, and a memory hacking library are included
+      for this.  It uses one simple **config file per game** which can be
+      exchanged with others. **Example configs** for games which allow cheating
+      are included.  These also come with **automatic adaptation** for dynamic
+      memory so that you can use them right away on your system after executing
+      it.
+
+      Furthermore, security measures like **ASLR/PIC/PIE are bypassed**.
+      Together with **universal checks**, reliable and stable static memory
+      cheating is provided.  Ugtrain works with most C/C++ games on Linux this
+      way. With **scanmem** it integrates the best memory search on Linux and
+      there is even **no need for root privileges**.
+    '';
+    homepage = https://github.com/ugtrain/ugtrain;
+    license = licenses.gpl3;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with maintainers; [ elitak ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b61e1cc2ef3b..bbd42e711dbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9173,6 +9173,8 @@ in
     inherit (darwin.apple_sdk.frameworks) CoreFoundation;
   };
 
+  ugtrain = callPackage ../development/tools/misc/ugtrain { };
+
   uhd = callPackage ../development/tools/misc/uhd { };
 
   uisp = callPackage ../development/tools/misc/uisp { };
