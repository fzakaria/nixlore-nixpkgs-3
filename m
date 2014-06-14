From: "Ricky Elrod" <ricky@elrod.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update spawn-fcgi to 1.6.4
Date: Sat, 14 Jun 2014 05:01:29 +0000
Message-ID: <2934.patch.379c2731b217@nixpkgs.nixlore.dev>
In-Reply-To: <2934@nixpkgs.nixlore.dev>
References: <2934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2934/commits/379c2731b2175eb66738ab56fc13df8971ff0f26
X-GitHub-Login: relrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ricky Elrod <ricky@elrod.me>
---
 pkgs/servers/http/spawn-fcgi/default.nix        |  6 ++----
 pkgs/servers/http/spawn-fcgi/show_version.patch | 14 --------------
 2 files changed, 2 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/servers/http/spawn-fcgi/show_version.patch

diff --git a/pkgs/servers/http/spawn-fcgi/default.nix b/pkgs/servers/http/spawn-fcgi/default.nix
index 7c11aa8e8378..b39e2b8fbf76 100644
--- a/pkgs/servers/http/spawn-fcgi/default.nix
+++ b/pkgs/servers/http/spawn-fcgi/default.nix
@@ -2,17 +2,15 @@
 
 stdenv.mkDerivation rec {
   name = "spawn-fcgi-${version}";
-  version = "1.6.3";
+  version = "1.6.4";
 
   src = fetchsvn {
     url = "svn://svn.lighttpd.net/spawn-fcgi/tags/spawn-fcgi-${version}";
-    sha256 = "06f0zw3rja42d9vg8j68nqkm3mn5pfzzhwfadpvs4aidh6kz9p42";
+    sha256 = "07r6nwbg4881mdgp0hqh80c4x9wb7jg6cgc84ghwhfbd2abc2iq5";
   };
 
   buildInputs = [ automake autoconf ];
 
-  patches = [ ./show_version.patch ];
-
   preConfigure = ''
     ./autogen.sh
   '';
diff --git a/pkgs/servers/http/spawn-fcgi/show_version.patch b/pkgs/servers/http/spawn-fcgi/show_version.patch
deleted file mode 100644
index 90c64ed66209..000000000000
--- a/pkgs/servers/http/spawn-fcgi/show_version.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/spawn-fcgi.c b/src/spawn-fcgi.c
-index 7f3f594..2f1046f 100644
---- a/src/spawn-fcgi.c
-+++ b/src/spawn-fcgi.c
-@@ -405,8 +405,7 @@ static int find_user_group(const char *user, const char *group, uid_t *uid, gid_
- 
- static void show_version () {
- 	write(1, CONST_STR_LEN(
--		PACKAGE_DESC \
--		"Build-Date: " __DATE__ " " __TIME__ "\n"
-+		PACKAGE_DESC "\n"
- 	));
- }
- 
