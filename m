From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] pythonPackages.nibabel: 2.0.2 -> 2.2.0
Date: Sat, 20 Jan 2018 11:04:43 +0000
Message-ID: <34077.patch.0b47691400be@nixpkgs.nixlore.dev>
In-Reply-To: <34077@nixpkgs.nixlore.dev>
References: <34077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34077/commits/0b47691400befd31e4d20345b4259c0bef0ebc77
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3248b7e351d9..02ae205b708e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11331,17 +11331,18 @@ in {
   });
 
   nibabel = buildPythonPackage rec {
-    version = "2.0.2";
+    version = "2.2.0";
     name = "nibabel-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/n/nibabel/${name}.tar.gz";
-      sha256 = "0k8mv5zmwb6vc8kwrydl3pp0pnw937rf5mz10figkxczrw6dkk7h";
+      sha256 = "1h6nhi1s2ab7sdyyl3qjnvlw0kggcnam7vn4b3z56ay20596kvhw";
     };
 
     propagatedBuildInputs = with self; [
       numpy
       nose
+      six
     ];
 
     # Failing tests
