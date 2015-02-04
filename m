From: "Joseph Abrahamson" <me@jspha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Platforms for libev derivation to include darwin
Date: Wed, 04 Feb 2015 20:44:27 +0000
Message-ID: <6155.patch.a97e70ee8594@nixpkgs.nixlore.dev>
In-Reply-To: <6155@nixpkgs.nixlore.dev>
References: <6155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6155/commits/a97e70ee8594dd036ba67f5954f4ebf5d709d1bc
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libev/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libev/default.nix b/pkgs/development/libraries/libev/default.nix
index b0c74c9e54c4..c2833c36a75b 100644
--- a/pkgs/development/libraries/libev/default.nix
+++ b/pkgs/development/libraries/libev/default.nix
@@ -21,6 +21,6 @@ rec {
       a.lib.maintainers.raskin
     ];
     platforms = with a.lib.platforms;
-      linux ++ freebsd;
+      linux ++ freebsd ++ darwin;
   };
 }
