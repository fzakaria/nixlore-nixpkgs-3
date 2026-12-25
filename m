From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow-bin.cuda: fix build
Date: Fri, 25 Dec 2026 18:10:18 +0000
Message-ID: <607327.patch.985db73b278c@nixpkgs.nixlore.dev>
In-Reply-To: <607327@nixpkgs.nixlore.dev>
References: <607327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607327/commits/985db73b278c18766f29938bc21c74725d749422
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/tensorflow/bin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index ce84c1fae818..31d6d76c9440 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -252,6 +252,9 @@ buildPythonPackage (finalAttrs: {
     "tensorflow.python.framework"
   ];
 
+  # postFixup renames .dist-info to `tensorflow`, which does not match `pname = "tensorflow-gpu"`
+  dontCheckPythonMetadata = cudaSupport;
+
   meta = {
     description = "Computation using data flow graphs for scalable machine learning";
     homepage = "http://tensorflow.org";
