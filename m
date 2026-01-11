From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] quiver-launcher: use steam runtime on all Linux platforms
Date: Sun, 11 Jan 2026 05:18:47 +0000
Message-ID: <478929.patch.376d5988007d@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/376d5988007d4697ca026bd60f1bf2b3f3c218da
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quiver-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quiver-launcher/package.nix b/pkgs/by-name/qu/quiver-launcher/package.nix
index 60e6b74c5f52..9699cdf3778d 100644
--- a/pkgs/by-name/qu/quiver-launcher/package.nix
+++ b/pkgs/by-name/qu/quiver-launcher/package.nix
@@ -9,8 +9,8 @@
   extraEnv ? { },
 }:
 
-# steam.buildRuntimeEnv needs the i686 package set
-if stdenv.hostPlatform.system != "x86_64-linux" then
+# steam.buildRuntimeEnv is Linux-only
+if !stdenv.hostPlatform.isLinux then
   quiver-launcher-unwrapped
 else
   steam.buildRuntimeEnv {
