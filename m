From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] quiver-launcher: use steam runtime on all Linux platforms
Date: Sun, 20 Dec 2026 20:18:28 +0000
Message-ID: <605185.patch.7319ab40c65b@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/7319ab40c65bd33351bc6bb35eab4343bb20104d
X-GitHub-Login: keenanweaver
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
