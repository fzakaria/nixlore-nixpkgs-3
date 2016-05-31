From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] manual strip broke crossDrv. no clue why it was ever added; should be automatic
Date: Tue, 31 May 2016 16:46:28 +0000
Message-ID: <15867.patch.e8ca9dca5302@nixpkgs.nixlore.dev>
In-Reply-To: <15867@nixpkgs.nixlore.dev>
References: <15867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15867/commits/e8ca9dca5302c86cb56a8bca1d3bc1a7b3435e85
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 383b2f5cc464..0ea6b4b938b2 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -72,9 +72,6 @@ in
       # Get rid of more unnecessary stuff.
       rm -rf $out/var $out/sbin/sln
 
-      for i in $out/lib/*.a; do
-          strip -S "$i"
-      done
       # Put libraries for static linking in a separate output.  Note
       # that libc_nonshared.a and libpthread_nonshared.a are required
       # for dynamically-linked applications.
