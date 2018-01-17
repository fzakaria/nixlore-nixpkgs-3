From: "Valentin Heidelberger" <github@valentinsblog.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hypothesis: fix tests
Date: Wed, 17 Jan 2018 16:24:32 +0000
Message-ID: <33983.patch.259fb14cd3ee@nixpkgs.nixlore.dev>
In-Reply-To: <33983@nixpkgs.nixlore.dev>
References: <33983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33983/commits/259fb14cd3ee3943a1a4104b2c49ca7349d5f0c8
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 8800230d6d93..91939d146887 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -19,13 +19,19 @@ buildPythonPackage rec {
     repo = "hypothesis-python";
     rev = "${version}";
     sha256 = "1lvhd8jrwajyc5w1alb9vinsi97fjfqpkxkh8g8j527831lig0j0";
-  };
+ };
 
   checkInputs = stdenv.lib.optionals doCheck [ pytest pytest_xdist flake8 flaky mock];
   propagatedBuildInputs = stdenv.lib.optionals (pythonOlder "3.4") [ enum34 ];
 
   inherit doCheck;
 
+  # https://github.com/DRMacIver/hypothesis/issues/300
+  checkPhase = ''
+    rm tox.ini # This file changes how py.test runs and breaks it
+    py.test tests/cover
+  '';
+
   # Unsupport by upstream on certain versions
   # https://github.com/HypothesisWorks/hypothesis-python/issues/477
   disabled = pythonOlder "3.4" && pythonAtLeast "2.8";
