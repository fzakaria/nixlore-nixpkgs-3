From: "A Frederick Christensen" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webull-desktop: fix nettle dependency for contained custom curl
Date: Fri, 01 Jan 2027 23:49:59 +0000
Message-ID: <610361.patch.c4c68944daed@nixpkgs.nixlore.dev>
In-Reply-To: <610361@nixpkgs.nixlore.dev>
References: <610361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610361/commits/c4c68944daedd96728156514dd69a78343dde820
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webull-desktop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
index 4e8605ea129e..18d970cd9b6b 100644
--- a/pkgs/by-name/we/webull-desktop/package.nix
+++ b/pkgs/by-name/we/webull-desktop/package.nix
@@ -20,6 +20,7 @@
   libpq,
   libthai,
   libxrandr,
+  nettle_3,
   nss,
   p11-kit,
   unixodbc,
@@ -59,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-5rFC8OhelUdZ034mo2J+IngTdZW+gOOoYMQ1PkM15aA=";
       };
 
+      # gnutls >=3.8.14 does not provide -lnettle which is required by curl 8.10.0
+      buildInputs = ( previousAttrs.buildInputs or [ ] ) ++ [ nettle_3 ];
+
       # Keep the "CURL_GNUTLS_3" symbol which is sought by libwbhttpsclient.so
       # "fix-wakeup-consumption.patch" that is applied to newer versions of curl
       #                                is not needed and will not apply to curl-8.10.0
