From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apacheHttpd: fix build on darwin
Date: Sat, 15 Jun 2013 12:00:26 +0000
Message-ID: <633.patch.2735e9c8d6aa@nixpkgs.nixlore.dev>
In-Reply-To: <633@nixpkgs.nixlore.dev>
References: <633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/633/commits/2735e9c8d6aa444f4a07c26563cda71774d2ca0a
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove the gcc_s library from NIX_LDFLAGS (not available on darwin)
---
 pkgs/servers/http/apache-httpd/2.2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/apache-httpd/2.2.nix b/pkgs/servers/http/apache-httpd/2.2.nix
index ba0bde633584..23d18ad7c9c6 100644
--- a/pkgs/servers/http/apache-httpd/2.2.nix
+++ b/pkgs/servers/http/apache-httpd/2.2.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = "-iquote ${apr}/include/apr-1";
 
   # Required for ‘pthread_cancel’.
-  NIX_LDFLAGS = "-lgcc_s";
+  NIX_LDFLAGS = (if stdenv.isDarwin then "" else "-lgcc_s");
 
   configureFlags = ''
     --with-z=${zlib}
