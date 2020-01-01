From: "Vladimir Serov" <me@cab404.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.telega: Add VoIP support
Date: Wed, 01 Jan 2020 11:41:47 +0000
Message-ID: <76779.patch.35d97161a708@nixpkgs.nixlore.dev>
In-Reply-To: <76779@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779/commits/35d97161a708810581f16f832938988e02d4259e
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: adisbladis <adisbladis@gmail.com>
---
 .../editors/emacs-modes/melpa-packages.nix    |  6 ++-
 .../editors/emacs-modes/telega/libtgvoip.nix  | 48 +++++++++++++++++++
 2 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index f5adf6319138..0d80ff3b244a 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -296,7 +296,10 @@ let
 
         # Telega has a server portion for it's network protocol
         telega = super.telega.overrideAttrs (old: {
-          buildInputs = old.buildInputs ++ [ pkgs.tdlib ];
+          buildInputs = old.buildInputs ++ [
+            pkgs.tdlib
+            (pkgs.callPackage ./telega/libtgvoip.nix {})
+          ];
           nativeBuildInputs = [ pkgs.pkg-config ];
 
           postPatch = ''
@@ -310,6 +313,7 @@ let
           '';
 
           postBuild = ''
+            export WITH_VOIP=t
             cd source/server
             make
             cd -
diff --git a/pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix b/pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix
new file mode 100644
index 000000000000..f6c480a0680c
--- /dev/null
+++ b/pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix
@@ -0,0 +1,48 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, libopus
+, openssl
+, libpulseaudio
+, alsaLib
+, patchelf
+}:
+
+let
+  version = "2.4.4";
+
+in stdenv.mkDerivation {
+  pname = "libtgvoip";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "grishka";
+    repo = "libtgvoip";
+    rev = version;
+    sha256 = "122kn3jx6v0kkldlzlpzvlwqxgp6pmzxsjhrhcxw12bx9c08sar5";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ pkg-config ]
+    ++ lib.optional stdenv.isLinux patchelf;
+  buildInputs = [ libopus openssl  ]
+    ++ lib.optionals stdenv.isLinux [ alsaLib libpulseaudio ];
+
+  # libtgvoip wants to dlopen libpulse and libasound, so tell it where they are.
+  postFixup = lib.optionalString stdenv.isLinux ''
+    so=$(readlink -f $out/lib/libtgvoip.so)
+    patchelf --set-rpath ${lib.makeLibraryPath [ libpulseaudio alsaLib ]}:$(patchelf --print-rpath "$so") "$so"
+  '';
+
+  meta = {
+    description = ''
+      A collection of libraries and header files for implementing telephony functionality into custom Telegram clients.
+    '';
+    license = lib.licenses.unlicense;
+  };
+
+}
