From: "Alberth Matos" <alberth@matos.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] include patch from Mr-Stoneman (https://github.com/NixOS/nixpkgs/pull/606243\#issuecomment-8094016171)
Date: Wed, 23 Dec 2026 02:12:15 +0000
Message-ID: <606243.patch.a12a295dab15@nixpkgs.nixlore.dev>
In-Reply-To: <606243@nixpkgs.nixlore.dev>
References: <606243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606243/commits/a12a295dab15a67f32498cf88d786135e0eaded4
X-GitHub-Login: amatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/za/zapp/package.nix b/pkgs/by-name/za/zapp/package.nix
index cce34e480273..a37012f3552a 100644
--- a/pkgs/by-name/za/zapp/package.nix
+++ b/pkgs/by-name/za/zapp/package.nix
@@ -2,6 +2,7 @@
   lib,
   udev,
   stdenv,
+  cacert,
   pkg-config,
   rustPlatform,
   fetchFromGitHub,
@@ -30,6 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     udev
   ];
 
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    cacert
+  ];
+
   cargoHash = "sha256-0+FVXlEoQgG99AuOOfS8F6NJSsyAahz8ClrH/8pDvno=";
   passthru.updateScript = nix-update-script { };
   nativeInstallCheckInputs = [ versionCheckHook ];
