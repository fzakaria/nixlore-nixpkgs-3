From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] netbsd: remove broken attributes
Date: Sat, 28 Apr 2018 01:38:50 +0000
Message-ID: <39636.patch.a026242e4a23@nixpkgs.nixlore.dev>
In-Reply-To: <39636@nixpkgs.nixlore.dev>
References: <39636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39636/commits/a026242e4a2353d33dea47c09617f0988eae779f
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 42633232c71a..e382fcbb9f0d 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -287,7 +287,7 @@ let
   };
 
 in rec {
-  inherit compat libc libutil install make mtree netBSDDerivation;
+  inherit compat install make netBSDDerivation;
 
   getent = netBSDDerivation {
     path = "usr.bin/getent";
