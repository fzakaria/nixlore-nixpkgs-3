From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linux stdenv: Propagate linuxHeaders from stage2
Date: Sun, 16 Nov 2014 00:19:41 +0000
Message-ID: <4998.patch.e9b9afd66951@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998/commits/e9b9afd66951f9e2a2ecded5ff12041cfcb56ba7
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 5225fb567063..9a8b60ab5668 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -204,7 +204,7 @@ rec {
     name = "bootstrap-gcc-wrapper";
 
     overrides = pkgs: {
-      inherit (stage2.pkgs) binutils perl paxctl glibc;
+      inherit (stage2.pkgs) binutils perl paxctl glibc linuxHeaders;
       bash = pkgs.bash.override { combineWithLibc = true; };
       glibc-bash-final = pkgs.callPackage ./glibc-with-shell.nix {};
     };
