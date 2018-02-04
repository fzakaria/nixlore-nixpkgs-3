From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] squid4: hack to detect our libxml2
Date: Sun, 04 Feb 2018 08:31:50 +0000
Message-ID: <34581.patch.291b05ee21a6@nixpkgs.nixlore.dev>
In-Reply-To: <34581@nixpkgs.nixlore.dev>
References: <34581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34581/commits/291b05ee21a6b822e999566febf9e419e45936da
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/squid/4.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/squid/4.nix b/pkgs/servers/squid/4.nix
index 62f0b7c001b5..4a4502a69393 100644
--- a/pkgs/servers/squid/4.nix
+++ b/pkgs/servers/squid/4.nix
@@ -13,6 +13,10 @@ stdenv.mkDerivation rec {
     perl openldap db cyrus_sasl expat libxml2 openssl
   ] ++ stdenv.lib.optionals stdenv.isLinux [ libcap pam ];
 
+  prePatch = ''
+    substituteInPlace configure --replace "/usr/local/include/libxml2" "${libxml2.dev}/include/libxml2"
+  '';
+
   configureFlags = [
     "--enable-ipv6"
     "--disable-strict-error-checking"
