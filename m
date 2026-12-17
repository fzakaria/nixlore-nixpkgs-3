From: "SHADOW-x78" <107577376+shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] orbiscreen: enable __structuredAttrs
Date: Thu, 17 Dec 2026 20:43:18 +0000
Message-ID: <603919.patch.67f0c0825d4a@nixpkgs.nixlore.dev>
In-Reply-To: <603919@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919/commits/67f0c0825d4a353a26aa7ba2f255501c440d6f7a
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217204318.uHD5m5JcD42fJTnOo1ktZT8YZnn0TxB-BlYdjkwwUFk@z>

---
 pkgs/by-name/or/orbiscreen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/or/orbiscreen/package.nix b/pkgs/by-name/or/orbiscreen/package.nix
index de1a6a8be1b1..c15b4997fb3e 100644
--- a/pkgs/by-name/or/orbiscreen/package.nix
+++ b/pkgs/by-name/or/orbiscreen/package.nix
@@ -26,6 +26,8 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-MUUo0nGY8S8BWRXH/i43g5pnWzivaFcpYfemCZRoJQM=";
   };
 
+  __structuredAttrs = true;
+
   cargoLock.lockFile = ./Cargo.lock;
 
   nativeBuildInputs = [
