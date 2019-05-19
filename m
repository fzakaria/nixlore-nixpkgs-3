From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint: added a fork for Lenovo ThinkPad
Date: Sun, 19 May 2019 22:34:56 +0000
Message-ID: <61546.c493797794@nixpkgs.nixlore.dev>
In-Reply-To: <61546@nixpkgs.nixlore.dev>
References: <61546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61546#issuecomment-493797794
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I'm sorry, it appears my suggestion breaks the urls.

This patch should fix that, also remove the `if` for the `src`.

patch
```diff
diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
index fa6282cec99..fc4a8c7c342 100644
--- a/pkgs/development/libraries/libfprint/default.nix
+++ b/pkgs/development/libraries/libfprint/default.nix
@@ -7,18 +7,19 @@ stdenv.mkDerivation rec {
   pname = "libfprint" + stdenv.lib.optionalString thinkpad "-thinkpad";
   version = "0.99.0";
 
-  src =
-    if thinkpad then
-      fetchFromGitHub {
-        owner = "3v1n0";
-        repo = pname;
-        rev = "2e2e3821717e9042e93a995bdbd3d00f2df0be9c";
-        sha256 = "1vps1wrp7hskf13f7jrv0dwry2fcid76x2w463wplngp63cj7b3b";
-      }
-    else fetchurl {
-      url = "https://gitlab.freedesktop.org/${pname}/${pname}/uploads/82ba3cef5bdf72997df711eacdb13c0f/${pname}-${version}.tar.xz";
+  src = {
+    libfprint-thinkpad = fetchFromGitHub {
+      owner = "3v1n0";
+      repo = "libfprint";
+      rev = "2e2e3821717e9042e93a995bdbd3d00f2df0be9c";
+      sha256 = "1vps1wrp7hskf13f7jrv0dwry2fcid76x2w463wplngp63cj7b3b";
+    };
+
+    libfprint = fetchurl {
+      url = "https://gitlab.freedesktop.org/libfprint/libfprint/uploads/82ba3cef5bdf72997df711eacdb13c0f/libfprint-${version}.tar.xz";
       sha256 = "16r4nl40y0jri57jiqmdz4s87byblx22lbhyvqpljd6mqm5rg187";
     };
+  }.${pname};
 
   buildInputs = [ libusb pixman glib nss gtk3 ]
     ++ stdenv.lib.optional thinkpad openssl;
@@ -28,7 +29,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [ "-Dudev_rules_dir=lib/udev/rules.d" "-Dx11-examples=false" ];
 
   preConfigure = ''
-    substituteInPlace ${pname}/meson.build \
+    substituteInPlace libfprint/meson.build \
       --replace /bin/echo ${coreutils}/bin/echo
   '';
 
diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
index 2297b8cdca4..b43be1a6924 100644
--- a/pkgs/tools/security/fprintd/default.nix
+++ b/pkgs/tools/security/fprintd/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   version = "0.8.1";
 
   src = fetchurl {
-    url = "https://gitlab.freedesktop.org/libfprint/${pname}/uploads/bdd9f91909f535368b7c21f72311704a/${pname}-${version}.tar.xz";
+    url = "https://gitlab.freedesktop.org/libfprint/fprintd/uploads/bdd9f91909f535368b7c21f72311704a/fprintd-${version}.tar.xz";
     sha256 = "124s0g9syvglgsmqnavp2a8c0zcq8cyaph8p8iyvbla11vfizs9l";
   };
 
```
