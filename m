From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.dlib: disable AVX instructions during checkPhase
Date: Wed, 24 Oct 2018 18:36:56 +0000
Message-ID: <49070.patch.ac499a345ae6@nixpkgs.nixlore.dev>
In-Reply-To: <49070@nixpkgs.nixlore.dev>
References: <49070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49070/commits/ac499a345ae698d07bf240ca13bb37b4b4501c4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c495cdabdee..164e7504e8bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -964,6 +964,10 @@ in {
   dlib = buildPythonPackage rec {
     inherit (pkgs.dlib) name src nativeBuildInputs meta buildInputs;
 
+    checkPhase = ''
+      ${python.interpreter} nix_run_setup test --no USE_AVX_INSTRUCTIONS
+    '';
+
     patches = [ ../development/python-modules/dlib/build-cores.patch ];
 
     checkInputs = with self; [ pytest ];
