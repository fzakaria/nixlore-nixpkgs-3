From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulnix: 1.3.4 -> 1.4.0
Date: Mon, 04 Dec 2017 09:16:44 +0000
Message-ID: <32301.patch.10c2dcef8215@nixpkgs.nixlore.dev>
In-Reply-To: <32301@nixpkgs.nixlore.dev>
References: <32301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32301/commits/10c2dcef821525d42fe0d160cc9d7d0925cc8066
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new vulnix release contains auto-detection of CVE patches.
---
 pkgs/tools/security/vulnix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
index c86891d8ccd8..b2cbb005ae7c 100644
--- a/pkgs/tools/security/vulnix/default.nix
+++ b/pkgs/tools/security/vulnix/default.nix
@@ -3,11 +3,11 @@
 pythonPackages.buildPythonApplication rec {
   name = "${pname}-${version}";
   pname = "vulnix";
-  version = "1.3.4";
+  version = "1.4.0";
 
   src = pythonPackages.fetchPypi {
     inherit pname version;
-    sha256 = "1js1i86pgkkqc9yzp1rck7rmaz79klv4048r9z7v56fam0a6sg05";
+    sha256 = "19kfqxlrigrgwn74x06m70ar2fhyhic5kfmdanjwjcbaxblha3l8";
   };
 
   buildInputs = with pythonPackages; [ flake8 pytest pytestcov ];
