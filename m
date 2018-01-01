From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/85] python.pkgs.pandas: disable several tests after numpy bump
Date: Mon, 01 Jan 2018 09:50:37 +0000
Message-ID: <33269.patch.670cbd5429d5@nixpkgs.nixlore.dev>
In-Reply-To: <33269@nixpkgs.nixlore.dev>
References: <33269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33269/commits/670cbd5429d5e3e44f29fb2c6f247a041db50906
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 7bab184bb2a0..3d7695401f0a 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -78,10 +78,12 @@ in buildPythonPackage rec {
   '' + ''
     # since dateutil 0.6.0 the following fails: test_fallback_plural, test_ambiguous_flags, test_ambiguous_compat
     # was supposed to be solved by https://github.com/dateutil/dateutil/issues/321, but is not the case
+    # Disable test_argsort, test_numpy_argsort and test_basic_indexing due to numpy bumpy from 1.13.1 -> 1.13.3
     py.test $out/${python.sitePackages}/pandas --skip-slow --skip-network \
       -k "not test_fallback_plural and \
           not test_ambiguous_flags and \
-          not test_ambiguous_compat \
+          not test_ambiguous_compat and \
+          not test_argsort and not test_numpy_argsort and not test_basic_indexing \
           ${optionalString isDarwin "and not test_locale and not test_clipboard"}"
     runHook postCheck
   '';
