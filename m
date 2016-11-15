From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: 49.0.2 -> 50.0
Date: Tue, 15 Nov 2016 15:27:26 +0000
Message-ID: <20437.patch.8d0e807347d9@nixpkgs.nixlore.dev>
In-Reply-To: <20437@nixpkgs.nixlore.dev>
References: <20437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20437/commits/8d0e807347d9a1e979c78c571fc7e1192b8b6746
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/default.nix | 4 ++--
 pkgs/development/libraries/nss/default.nix                | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/default.nix b/pkgs/applications/networking/browsers/firefox/default.nix
index 650f4a3006a2..29289c48f591 100644
--- a/pkgs/applications/networking/browsers/firefox/default.nix
+++ b/pkgs/applications/networking/browsers/firefox/default.nix
@@ -141,8 +141,8 @@ in {
 
   firefox-unwrapped = common {
     pname = "firefox";
-    version = "49.0.2";
-    sha512 = "e9daa62c8e645ec034f1435afb579ddb5c503db313ea0cc3e48b7508f8368028979de07ca1426cc4c0f3ae82756f39dcb3b349712d520b8503a34afbd443fb1e";
+    version = "50.0";
+    sha512 = "1v0lc2pn6varpy93vbjs2pl1c5d0vcnvq356zal1mh4wdyp6zvr8rzc5amwpp7h000w2l7pmp037wn9h0nwrzrcrdw3pk1qw8amacnc";
   };
 
   firefox-esr-unwrapped = common {
diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
index 841795383805..8c42d890f2d7 100644
--- a/pkgs/development/libraries/nss/default.nix
+++ b/pkgs/development/libraries/nss/default.nix
@@ -9,11 +9,11 @@ let
 
 in stdenv.mkDerivation rec {
   name = "nss-${version}";
-  version = "3.26";
+  version = "3.26.2";
 
   src = fetchurl {
-    url = "mirror://mozilla/security/nss/releases/NSS_3_26_RTM/src/${name}.tar.gz";
-    sha256 = "0r65s5q8kk0vr48s0zr8xi610k7h072lgkkpp4z6jlxr19bkly4i";
+    url = "mirror://mozilla/security/nss/releases/NSS_3_26_2_RTM/src/${name}.tar.gz";
+    sha256 = "0nhs2cxbk6npnnv590yd772nvwvxwwldkzf7sjrzmxgdjwphm90k";
   };
 
   buildInputs = [ nspr perl zlib sqlite ];
