From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.pydantic: fix CVE-2026-133424
Date: Thu, 24 Dec 2026 09:41:24 +0000
Message-ID: <606832.patch.8fd760627fa8@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/8fd760627fa853ef938c5dd6739fb70e551f2ac4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094124.fEFuAgFeCpnXdBxL_ffPrlPruZGrLa2K9Ufa-L-FjdQ@z>

Skip Python test hunks requiring newer fixtures.
---
 .../python-modules/pydantic-core/default.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index 190cb1a03930..ce993c281e53 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -40,6 +40,17 @@ let
         url = "https://github.com/pydantic/pydantic/commit/b4028f9d87e34750e53be0ba011d70f3c0fcc94e.patch";
         hash = "sha256-lDsvom0Lcb5a/ukASiR9kyxJkB1s/nqX22yNmr+MryE=";
       })
+      (fetchpatch {
+        pname = "CVE-2026-133424";
+        name = "CVE-2026-133424.patch";
+        url = "https://github.com/pydantic/pydantic/commit/34491f5328f168f14e3769cd5f0f83c0af0f4778.patch";
+        includes = [
+          "pydantic-core/src/validators/dataclass.rs"
+          "pydantic-core/src/validators/typed_dict.rs"
+          "pydantic-core/tests/validators/test_dataclasses.py"
+        ];
+        hash = "sha256-SdIFNdyG/0KYY5LfSUvmliGsGtvcVvOtVaSmwfwS8pU=";
+      })
     ];
 
     cargoDeps = rustPlatform.fetchCargoVendor {
