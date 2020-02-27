From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use a specific version in setup.py, instead of the scm_version
Date: Thu, 27 Feb 2020 14:07:09 +0000
Message-ID: <81184.patch.449cf15159c6@nixpkgs.nixlore.dev>
In-Reply-To: <81184@nixpkgs.nixlore.dev>
References: <81184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81184/commits/449cf15159c6c8289edf9d1723e83b5b99a857a0
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/sapi-python-client/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sapi-python-client/default.nix b/pkgs/development/python-modules/sapi-python-client/default.nix
index 09ed5d08ae84..155950dff2ce 100644
--- a/pkgs/development/python-modules/sapi-python-client/default.nix
+++ b/pkgs/development/python-modules/sapi-python-client/default.nix
@@ -11,6 +11,10 @@ buildPythonPackage rec {
         sha256 = "1xja4v5d30hy26lfys21vcz1lcs88v8mvjxwl2dc3wxx2pzdvcf6";
     };
 
+    postPatch = ''
+        sed -i 's|use_scm_version=True|version="${version}"|' setup.py
+    '';
+
     doCheck = false; # requires API token and an active keboola bucket
 
     nativeBuildInputs = [ git setuptools_scm ]; 
