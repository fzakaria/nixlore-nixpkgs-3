From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bambi: re-enable test_beta_regression
Date: Sat, 02 Jan 2027 13:13:56 +0000
Message-ID: <610547.patch.86c46c67e360@nixpkgs.nixlore.dev>
In-Reply-To: <610547@nixpkgs.nixlore.dev>
References: <610547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610547/commits/86c46c67e360e40925ad31855c927655fb3e8e74
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102131356.IaZaA8KgrlY8jm0sVgNRAj7NaIEgfEAr5rwL5tc5zrc@z>

Upstream relaxed the posterior predictive bounds in 0.16.0 via https://github.com/bambinos/bambi/pull/869, making this skip unnecessary.

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/bambi/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index e19ef736ff3c..99f51c8c607b 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -89,10 +89,6 @@ buildPythonPackage (finalAttrs: {
     # ValueError: dtype attribute is not a valid dtype instance
     "test_vonmises_regression"
 
-    # AssertionError: assert (<xarray.DataArray 'yield' ()> Size: 1B\narray(False) & <xarray.DataArray 'yield' ()> Size: 1B\narray(False))
-    # https://github.com/bambinos/bambi/issues/888
-    "test_beta_regression"
-
     # Failing since blackjax was updated to 1.4
     # ValueError: cannot select an axis to squeeze out which has size not equal to one,
     # got shape=(4, 2) and dimensions=(0,)
