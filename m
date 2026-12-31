From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] awsebcli: fix build
Date: Thu, 31 Dec 2026 14:55:54 +0000
Message-ID: <609852.patch.073742d3fa87@nixpkgs.nixlore.dev>
In-Reply-To: <609852@nixpkgs.nixlore.dev>
References: <609852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609852/commits/073742d3fa875d20e5d442e6667768d256535bbe
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/aw/awsebcli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index 7557834b8fa7..3fb3d7bef682 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -18,6 +18,7 @@ let
           hash = "sha256-NC4n21SmYW3RiS7QuzWXoifO4z3C2FVgQm3xf8qQcFg=";
         };
         patches = [ ];
+        postPatch = "";
         build-system = old.build-system or [ ] ++ (with python.pkgs; [ setuptools ]);
         doCheck = false;
       });
@@ -45,6 +46,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "pathspec"
     "packaging"
     "PyYAML"
+    "python-dateutil"
     "six"
     "termcolor"
     "urllib3"
@@ -63,6 +65,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     requests
     semantic-version
     setuptools
+    six
     tabulate
     termcolor
     wcwidth
