From: "Gabriel Gonzalez" <gabriel@awakenetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Remove unnecessary `temporary.tar` from `stage1-path` derivation
Date: Sat, 14 Oct 2017 03:23:43 +0000
Message-ID: <30399.patch.a79684f98ede@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399/commits/a79684f98edeb57f71f0c83a3a2d43e5ffadfa68
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... as suggested by @taktoa

I also took the liberty of using long flag names for clarity
---
 doc/bootstrap.xml | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/doc/bootstrap.xml b/doc/bootstrap.xml
index f050d8ee69ab..f3aa32532a9a 100644
--- a/doc/bootstrap.xml
+++ b/doc/bootstrap.xml
@@ -67,11 +67,9 @@ with rec {
     builder = builtin-paths.shell;
     args = [
       (builtins.toFile "nixpkgs-unpacker" ''
-        "$coreutils/mkdir" -p "$out"
+        "$coreutils/mkdir" --parents "$out"
         cd "$out"
-        "$gzip" -c -d "$tarball" > temporary.tar
-        "$tar" -xf temporary.tar --strip-components=1
-        "$coreutils/rm" temporary.tar
+        "$gzip" --decompress < "$tarball" | "$tar" --extract --strip-components=1
       '')
     ];
 
