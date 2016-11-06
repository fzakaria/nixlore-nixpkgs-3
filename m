From: "Igor Sharonov" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.hypothesis: fixes pytest version
Date: Sun, 06 Nov 2016 15:57:06 +0000
Message-ID: <20223.patch.b763dfb03dbc@nixpkgs.nixlore.dev>
In-Reply-To: <20223@nixpkgs.nixlore.dev>
References: <20223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20223/commits/b763dfb03dbc830dabbe8034e8f2b9e210b2b245
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b44676c72e45..915ae0b7b3e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7888,7 +7888,8 @@ in {
   };
 
   lti = let
-    self' = (self.override {self = self';}) // {pytest = self.pytest_27;};
+    # hypothesis (dependency of oauthlib) can't be built with pytest_27
+    self' = (self.override {self = self';}) // {pytest = self.pytest_27; hypothesis = self.hypothesis; };
     mock_1_0_1 = self'.mock.overrideDerivation (_: rec {
       name = "mock-1.0.1";
       propagatedBuildInputs = null;
@@ -12338,7 +12339,8 @@ in {
       sha256 = "030rf4gn4b0hylr90wazilwa3bc038fcqng0wibcx67mqaq035n4";
     };
 
-    buildInputs = with self; [ flake8 pytest flaky ];
+    # need pytest_29: https://github.com/HypothesisWorks/hypothesis-python/issues/380
+    buildInputs = with self; [ flake8 pytest_29 flaky ];
     propagatedBuildInputs = with self; ([ uncompyle6 ] ++ optionals isPy27 [ enum34  ]);
 
     # https://github.com/DRMacIver/hypothesis/issues/300
