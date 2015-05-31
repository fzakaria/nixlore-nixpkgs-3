From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] stdenv/darwin: Add ca-bundle support
Date: Sun, 31 May 2015 02:39:02 +0000
Message-ID: <8082.patch.3e8778952153@nixpkgs.nixlore.dev>
In-Reply-To: <8082@nixpkgs.nixlore.dev>
References: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082/commits/3e8778952153c096aa9fce807ddce221e54d2f4d
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index ac396ecdf12b..057562c3938e 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -23,6 +23,7 @@ rec {
     fetchurl = import ../../build-support/fetchurl {
       inherit stdenv;
       curl = bootstrapTools;
+      ca_cert_file = "${bootstrapTools}/etc/ssl/certs/ca-bundle.crt";
     };
 
     stdenv = import ../generic {
