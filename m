From: "Adrien Devresse" <adrien.devresse@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neuron: fix issue with incorrectly prefixed python path
Date: Thu, 01 Sep 2016 11:43:09 +0000
Message-ID: <18187.patch.28d2d78b5512@nixpkgs.nixlore.dev>
In-Reply-To: <18187@nixpkgs.nixlore.dev>
References: <18187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18187/commits/28d2d78b551291d8af192948e15cfe3fbb613ea8
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/neuron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
index b7616e7e7637..5d69b1f29e73 100644
--- a/pkgs/applications/science/biology/neuron/default.nix
+++ b/pkgs/applications/science/biology/neuron/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     ## standardise python neuron install dir if any
     if [[ -d $out/lib/python ]]; then
         mkdir -p ''${out}/${python.sitePackages}
-        mv ''${out}/lib/python  ''${out}/${python.sitePackages}
+        mv ''${out}/lib/python/*  ''${out}/${python.sitePackages}/
     fi
   ''];
   
