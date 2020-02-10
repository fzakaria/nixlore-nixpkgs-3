From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pysaml2: add patch for CVE-2020-5390
Date: Mon, 10 Feb 2020 22:41:30 +0000
Message-ID: <79773.patch.e416d0f0437c@nixpkgs.nixlore.dev>
In-Reply-To: <79773@nixpkgs.nixlore.dev>
References: <79773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79773/commits/e416d0f0437c8dc2de634e88e0bc5d07c6ca315f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysaml2/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
index 03a6251267c0..a0c2818761a8 100644
--- a/pkgs/development/python-modules/pysaml2/default.nix
+++ b/pkgs/development/python-modules/pysaml2/default.nix
@@ -30,8 +30,17 @@ buildPythonPackage rec {
       url = "https://github.com/IdentityPython/pysaml2/commit/1d97d2d26f63e42611558fdd0e439bb8a7496a27.patch";
       sha256 = "0r6d6hkk6z9yw7aqnsnylii516ysmdsc8dghwmgnwvw6cm7l388p";
     })
+    (fetchpatch {
+      name = "CVE-2020-5390.patch";
+      url = "https://github.com/IdentityPython/pysaml2/commit/5e9d5acbcd8ae45c4e736ac521fd2df5b1c62e25.patch";
+      sha256 = "1axpvb8vhpxn85hgzkd87g88j4izwan6vng1wbpcw736qkr7248m";
+    })
   ];
 
+  postPatch = ''
+    substituteInPlace tests/test_xsw.py --replace "unittest.mock" "mock"
+  '';
+
   propagatedBuildInputs = [ cryptography defusedxml future pyopenssl dateutil pytz requests six ];
 
   checkInputs = [ mock pyasn1 pymongo pytest responses ];
