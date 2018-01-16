From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] pythonPackages.nibabel: 2.0.2 -> 2.2.0
Date: Tue, 16 Jan 2018 03:34:11 +0000
Message-ID: <33916.patch.7b0e038877aa@nixpkgs.nixlore.dev>
In-Reply-To: <33916@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916/commits/7b0e038877aa198615a12edd178193e6e844033d
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2467d1b6c81..9cb11ae816a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11316,17 +11316,18 @@ in {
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
