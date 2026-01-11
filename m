From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] openttd-jgrpp: drop redundant patches override
Date: Sun, 11 Jan 2026 05:18:21 +0000
Message-ID: <478929.patch.2a26e16807c5@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/2a26e16807c51eeef7fdb69f1057174e6d51ca6f
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-jgrpp/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/op/openttd-jgrpp/package.nix b/pkgs/by-name/op/openttd-jgrpp/package.nix
index b7c2fc7c8990..4efe58eaa51b 100644
--- a/pkgs/by-name/op/openttd-jgrpp/package.nix
+++ b/pkgs/by-name/op/openttd-jgrpp/package.nix
@@ -18,9 +18,6 @@ openttd.overrideAttrs (
       hash = "sha256-bkoxpndR6eUoKotKaPKXZ5BG4Xza2DtBF4NL5wmLxH0=";
     };
 
-    # openttd's CMake 4.5 fix is already in this source
-    patches = [ ];
-
     buildInputs = oldAttrs.buildInputs ++ [ zstd ];
 
     buildFlags = [
