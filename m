From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-fwextract: fix build
Date: Fri, 25 Dec 2026 16:59:11 +0000
Message-ID: <607297.patch.06552da5d99f@nixpkgs.nixlore.dev>
In-Reply-To: <607297@nixpkgs.nixlore.dev>
References: <607297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607297/commits/06552da5d99f23c8fec3b776fd9c27644ea4c384
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python library is called asahi_firmware, but it currently only
exposes a single entrypoint, asahi-fwextract, under which it is exposed
in nixpkgs.

A new hook complains about this, so update pname to asahi_firmware, but
keep asahi-fwextract as the nixpkgs attribute to avoid unnecessary churn
for end-users.
Also patch the version string to match the tag we fetch, to avoid yet
another hook failing the build.
---
 pkgs/by-name/as/asahi-fwextract/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/asahi-fwextract/package.nix b/pkgs/by-name/as/asahi-fwextract/package.nix
index f16b809eaf63..30c72adc8542 100644
--- a/pkgs/by-name/as/asahi-fwextract/package.nix
+++ b/pkgs/by-name/as/asahi-fwextract/package.nix
@@ -9,7 +9,7 @@
 }:
 
 python3.pkgs.buildPythonApplication rec {
-  pname = "asahi-fwextract";
+  pname = "asahi_firmware";
   version = "0.8.0";
   pyproject = true;
 
@@ -21,6 +21,8 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='0.1'" "version='${version}'"
     substituteInPlace asahi_firmware/img4.py \
       --replace-fail 'liblzfse.so' '${lzfse}/lib/liblzfse.so'
     substituteInPlace asahi_firmware/update.py \
