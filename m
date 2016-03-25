From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl3: fix build against recent openssl
Date: Fri, 25 Mar 2016 12:21:57 +0000
Message-ID: <14196.patch.b8d693f40dae@nixpkgs.nixlore.dev>
In-Reply-To: <14196@nixpkgs.nixlore.dev>
References: <14196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14196/commits/b8d693f40dae7f74080936af029ab9440d91dab1
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ancient curl3 does not support building against an
OpenSSL without SSLv2 support.  This "fixes" this problem
by 1) making TLSv1 the default; 2) causing selection of SSLv2 to
error out.

This patch was derived from
https://github.com/curl/curl/commit/c66b0b32fba175d5f096c944d8ec8f9f06299f4a
---
 pkgs/tools/networking/curl/7.15.nix       |  2 +-
 pkgs/tools/networking/curl/no-sslv2.patch | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/curl/no-sslv2.patch

diff --git a/pkgs/tools/networking/curl/7.15.nix b/pkgs/tools/networking/curl/7.15.nix
index 356c9b4f32d2..9ab58af54a44 100644
--- a/pkgs/tools/networking/curl/7.15.nix
+++ b/pkgs/tools/networking/curl/7.15.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     sha256 = "061bgjm6rv0l9804vmm4jvr023l52qvmy9qq4zjv4lgqhlljvhz3";
   };
 
-  patches = [ ./disable-ca-install.patch ];
+  patches = [ ./disable-ca-install.patch ./no-sslv2.patch ];
 
   # Zlib and OpenSSL must be propagated because `libcurl.la' contains
   # "-lz -lssl", which aren't necessary direct build inputs of
diff --git a/pkgs/tools/networking/curl/no-sslv2.patch b/pkgs/tools/networking/curl/no-sslv2.patch
new file mode 100644
index 000000000000..004d0b22b478
--- /dev/null
+++ b/pkgs/tools/networking/curl/no-sslv2.patch
@@ -0,0 +1,20 @@
+diff -ruN a/lib/ssluse.c b/lib/ssluse.c
+--- a/lib/ssluse.c	2005-08-11 00:57:27.000000000 +0200
++++ b/lib/ssluse.c	2016-03-25 13:10:55.637094954 +0100
+@@ -1139,13 +1139,14 @@
+   default:
+   case CURL_SSLVERSION_DEFAULT:
+     /* we try to figure out version */
+-    req_method = SSLv23_client_method();
++    req_method = TLSv1_client_method();
+     break;
+   case CURL_SSLVERSION_TLSv1:
+     req_method = TLSv1_client_method();
+     break;
+   case CURL_SSLVERSION_SSLv2:
+-    req_method = SSLv2_client_method();
++    failf(data, "OpenSSL was built without SSLv2 support");
++    return CURLE_SSL_CONNECT_ERROR;
+     break;
+   case CURL_SSLVERSION_SSLv3:
+     req_method = SSLv3_client_method();
