From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_tg:_0.22.0_=E2=86=92_0.37.0?=
Date: Sat, 01 Aug 2026 10:03:10 +0000
Message-ID: <548030.patch.f2caa71f913c@nixpkgs.nixlore.dev>
In-Reply-To: <548030@nixpkgs.nixlore.dev>
References: <548030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548030/commits/f2caa71f913c2aa8098daade15f3e5934dd9f94c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tg/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tg/tg/package.nix b/pkgs/by-name/tg/tg/package.nix
index c5e6eb585096..ff06c6c9397f 100644
--- a/pkgs/by-name/tg/tg/package.nix
+++ b/pkgs/by-name/tg/tg/package.nix
@@ -4,38 +4,43 @@
   python3Packages,
   stdenv,
   libnotify,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tg";
-  version = "0.22.0";
+  version = "0.37.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paul-nameless";
     repo = "tg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qzqYkksocR86QFmP75ZE93kMSVmdel+OTxPgt9uZHLI=";
+    hash = "sha256-BjWK7/P/xQ6M/JVBr+wulfFC89zN0DrnPT2n91GGmQU=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "poetry-core>=1.0.0,<2.0.0" "poetry-core"
+      --replace-fail "uv_build>=0.13.7,<0.14" "uv_build"
   ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     # Fix notifications on platforms other than darwin by providing notify-send
     sed -i 's|^NOTIFY_CMD = .*|NOTIFY_CMD = "${libnotify}/bin/notify-send {title} {message} -i {icon_path}"|' tg/config.py
   '';
 
-  build-system = [ python3Packages.poetry-core ];
+  build-system = [ python3Packages.uv-build ];
 
   dependencies = with python3Packages; [
-    mailcap-fix
     python-telegram
+    qrcode
+    standard-mailcap
   ];
 
   doCheck = false; # No tests
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Terminal client for telegram";
     mainProgram = "tg";
