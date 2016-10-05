From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] mongodb: remove sslv3 patch applied upstream
Date: Wed, 05 Oct 2016 15:06:09 +0000
Message-ID: <19263.patch.feac553ff2b9@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/feac553ff2b9228401624deb00db64421a466eca
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/asio-sslv3.patch | 25 ---------------------
 pkgs/servers/nosql/mongodb/default.nix      |  2 --
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/servers/nosql/mongodb/asio-sslv3.patch

diff --git a/pkgs/servers/nosql/mongodb/asio-sslv3.patch b/pkgs/servers/nosql/mongodb/asio-sslv3.patch
deleted file mode 100644
index dd5078861f0e..000000000000
--- a/pkgs/servers/nosql/mongodb/asio-sslv3.patch
+++ /dev/null
@@ -1,25 +0,0 @@
---- mongodb-src-r3.2.1/src/third_party/asio-asio-1-11-0/asio/include/asio/ssl/impl/context.ipp	2016-02-07 13:47:01.793930102 +0000
-+++ mongodb-src-r3.2.1/src/third_party/asio-asio-1-11-0/asio/include/asio/ssl/impl/context.ipp	2016-02-07 13:51:36.228890368 +0000
-@@ -88,6 +88,14 @@
-     handle_ = ::SSL_CTX_new(::SSLv2_server_method());
-     break;
- #endif // defined(OPENSSL_NO_SSL2)
-+#if defined(OPENSSL_NO_SSL3)
-+  case context::sslv3:
-+  case context::sslv3_client:
-+  case context::sslv3_server:
-+    asio::detail::throw_error(
-+        asio::error::invalid_argument, "context");
-+    break;
-+#else
-   case context::sslv3:
-     handle_ = ::SSL_CTX_new(::SSLv3_method());
-     break;
-@@ -97,6 +105,7 @@
-   case context::sslv3_server:
-     handle_ = ::SSL_CTX_new(::SSLv3_server_method());
-     break;
-+#endif
-   case context::tlsv1:
-     handle_ = ::SSL_CTX_new(::TLSv1_method());
-     break;
diff --git a/pkgs/servers/nosql/mongodb/default.nix b/pkgs/servers/nosql/mongodb/default.nix
index 2d8c38164f95..91ae7c2cb123 100644
--- a/pkgs/servers/nosql/mongodb/default.nix
+++ b/pkgs/servers/nosql/mongodb/default.nix
@@ -63,8 +63,6 @@ in stdenv.mkDerivation rec {
       # We remove the build flags from buildInfo data.
       ./forget-build-dependencies.patch
 
-      ./asio-sslv3.patch  # remove when using system asio
-
       (fetchpatch {
         url = https://projects.archlinux.org/svntogit/community.git/plain/trunk/boost160.patch?h=packages/mongodb;
         name = "boost160.patch";
