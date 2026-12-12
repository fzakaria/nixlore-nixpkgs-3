From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] valkey: 9.2.0 -> 9.2.2
Date: Sat, 12 Dec 2026 15:19:39 +0000
Message-ID: <601400.patch.9256d82c7c78@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/9256d82c7c78f215de8f4f20bbef5fdc1fbab3d6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151939.SgXEoTxOQfr4Oyl4ObjItyb5wWtrog4n3UqGcnFCM-o@z>

changelog: https://github.com/valkey-io/valkey/releases/tag/9.2.2

diff: https://github.com/valkey-io/valkey/compare/9.2.0...9.2.2
---
 pkgs/by-name/va/valkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index af76100539cf..359b57b80d6a 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "9.2.0";
+  version = "9.2.2";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-w64NFcv8n2+gdAOZpc6uWzbd2uoGcevD4ooXS3gh9oY=";
+    hash = "sha256-hGtcm02Ir8xRULg/vBD0p4uqZT3qyOAfSiY8O57uF0I=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
