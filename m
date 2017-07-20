From: "Dan Haraj" <dan@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.faker: 0.0.4 -> 0.7.18
Date: Thu, 20 Jul 2017 15:31:14 +0000
Message-ID: <27523.patch.e6ac1ff2e07a@nixpkgs.nixlore.dev>
In-Reply-To: <27523@nixpkgs.nixlore.dev>
References: <27523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27523/commits/e6ac1ff2e07abd96bfbc77e8c2f670deaa7cadaf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8ed854cf69e..d38425f78ec1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6143,13 +6143,16 @@ in {
   };
 
   faker = buildPythonPackage rec {
-    name = "faker-0.0.4";
-    disabled = isPy3k;
+    name = "faker-0.7.18";
+
+    # tests require packages not yet in nixpkgs
+    doCheck = false;
+
     src = pkgs.fetchurl {
-      url = mirror://pypi/F/Faker/Faker-0.0.4.tar.gz;
-      sha256 = "09q5jna3j8di0gw5yjx0dvlndkrk2x9vvqzwyfsvg3nlp8h38js1";
+      url = mirror://pypi/F/Faker/Faker-0.7.18.tar.gz;
+      sha256 = "0aglkfflpjlnzb6ffzlwshl40xqgv4aa7p1055i7g9wpqkrj02ri";
     };
-    buildInputs = with self; [ nose ];
+    buildInputs = with self; [ nose six dateutil ];
     meta = {
       description = "A Python library for generating fake user data";
       homepage    = http://pypi.python.org/pypi/Faker;
