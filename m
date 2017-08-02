From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch varnish vulnerability
Date: Wed, 02 Aug 2017 13:01:35 +0000
Message-ID: <27871.patch.b6b2da83dd53@nixpkgs.nixlore.dev>
In-Reply-To: <27871@nixpkgs.nixlore.dev>
References: <27871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27871/commits/b6b2da83dd534efe7fc670073c71bc317dccfef0
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/VSV00001.patch | 20 ++++++++++++++++++++
 pkgs/servers/varnish/default.nix    |  4 ++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/servers/varnish/VSV00001.patch

diff --git a/pkgs/servers/varnish/VSV00001.patch b/pkgs/servers/varnish/VSV00001.patch
new file mode 100644
index 000000000000..f7377a80d5f9
--- /dev/null
+++ b/pkgs/servers/varnish/VSV00001.patch
@@ -0,0 +1,20 @@
+diff -rc varnish-5.0.0/bin/varnishd/http1/cache_http1_vfp.c varnish-5.0.0-patched/bin/varnishd/http1/cache_http1_vfp.c
+*** varnish-5.0.0/bin/varnishd/http1/cache_http1_vfp.c	2016-09-15 11:24:09.000000000 +0200
+--- varnish-5.0.0-patched/bin/varnishd/http1/cache_http1_vfp.c	2017-08-02 14:52:08.310755766 +0200
+***************
+*** 155,161 ****
+  		if (q == NULL || *q != '\0')
+  			return (VFP_Error(vc, "chunked header number syntax"));
+  		cl = (ssize_t)cll;
+! 		if((uintmax_t)cl != cll)
+  			return (VFP_Error(vc, "bogusly large chunk size"));
+  
+  		vfe->priv2 = cl;
+--- 155,161 ----
+  		if (q == NULL || *q != '\0')
+  			return (VFP_Error(vc, "chunked header number syntax"));
+  		cl = (ssize_t)cll;
+!     if (cl < 0 || (uintmax_t)cl != cll)
+  			return (VFP_Error(vc, "bogusly large chunk size"));
+  
+  		vfe->priv2 = cl;
diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index e1376a6c59f5..3f99ef083440 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
     url = "http://repo.varnish-cache.org/source/${name}.tar.gz";
     sha256 = "0jizha1mwqk42zmkrh80y07vfl78mg1d9pp5w83qla4xn9ras0ai";
   };
+  patches = [
+    #https://varnish-cache.org/security/VSV00001.html
+    ./VSV00001.patch
+  ];
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
