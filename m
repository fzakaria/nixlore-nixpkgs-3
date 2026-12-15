From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smartmontools: enable strictDeps
Date: Tue, 15 Dec 2026 13:43:33 +0000
Message-ID: <602779.patch.6cdb973b1127@nixpkgs.nixlore.dev>
In-Reply-To: <602779@nixpkgs.nixlore.dev>
References: <602779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602779/commits/6cdb973b11275ee76cf9eaa7e79d42cf8746ceec
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartmontools/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index c20309345a91..dda9858aa188 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -7,6 +7,7 @@
   gnused,
   hostname,
   mailutils,
+  bashNonInteractive,
   systemdLibs,
   writeShellScript,
   nix-update,
@@ -57,7 +58,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [ systemdLibs ];
+  buildInputs = [
+    bashNonInteractive
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [
+    systemdLibs
+  ];
+
+  strictDeps = true;
   enableParallelBuilding = true;
 
   drivedb = fetchFromGitHub {
