From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Add pytest setup for fava
Date: Sat, 28 May 2016 16:36:32 +0000
Message-ID: <15785.patch.3f3d10622730@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785/commits/3f3d106227309dd820919bd5427a9c839685244b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 067c48de282c..5159da0406c1 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -57,6 +57,10 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1a5ws0amy2wf9vh4rxk9vn8822zfyizfprhrlnndwfps6mxd63np";
   };
 
+  buildInputs = with python3Packages; [ pytest ];
+
+  checkPhase = "py.test";
+
   propagatedBuildInputs = with python3Packages;
     [ flask dateutil pygments livereload wheel markdown2 flaskbabel tornado
       click
