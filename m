From: "Zack Grannan" <zgrannan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Increment version, fix tests
Date: Sat, 14 Jul 2018 12:59:23 +0000
Message-ID: <43525.patch.6d1113d3113e@nixpkgs.nixlore.dev>
In-Reply-To: <43525@nixpkgs.nixlore.dev>
References: <43525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43525/commits/6d1113d3113eb86986a4576ea3502125d023ea38
X-GitHub-Login: zgrannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/markdown-pp/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/markdown-pp/default.nix b/pkgs/tools/text/markdown-pp/default.nix
index 16221bed0a89..f479c221b65f 100644
--- a/pkgs/tools/text/markdown-pp/default.nix
+++ b/pkgs/tools/text/markdown-pp/default.nix
@@ -3,14 +3,17 @@
 with pythonPackages;
 buildPythonApplication rec {
   pname = "MarkdownPP";
-  version = "1.3";
-  doCheck = false;
-  propagatedBuildInputs = [ watchdog ];
+  version = "1.4";
+  propagatedBuildInputs = [ pillow watchdog ];
+  checkPhase = ''
+    cd test
+    PATH=$out/bin:$PATH ${python}/bin/${python.executable} test.py
+  '';
   src = fetchFromGitHub {
     owner = "jreese";
     repo = "markdown-pp";
-    rev = "8c1e3fb659ece44a2992b0e341dd5a0f2322a871";
-    sha256 = "1f9pbmjwnn04z6fl872rryzcssqsxcq5yzkpaqcmxgjj11hxbjlx";
+    rev = "v${version}";
+    sha256 = "1xmc0cxvvf6jzr7p4f0hm8icysrd44sy2kgff9b99lr1agwkmysq";
   };
   meta = with stdenv.lib; {
     description = "Preprocessor for Markdown files to generate a table of contents and other documentation needs";
