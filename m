From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] awsebcli: fix build
Date: Thu, 31 Dec 2026 14:55:54 +0000
Message-ID: <609852.patch.337bb4711689@nixpkgs.nixlore.dev>
In-Reply-To: <609852@nixpkgs.nixlore.dev>
References: <609852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609852/commits/337bb4711689a4b22e4044afb4d88773583d48c6
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231145554.rG55ovUKcWacm9y6canCdO9sx0Nzj-iLlfflxkQ8XI8@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/aw/awsebcli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index 7557834b8fa7..b807ed5f11a7 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -18,8 +18,10 @@ let
           hash = "sha256-NC4n21SmYW3RiS7QuzWXoifO4z3C2FVgQm3xf8qQcFg=";
         };
         patches = [ ];
+        postPatch = "";
         build-system = old.build-system or [ ] ++ (with python.pkgs; [ setuptools ]);
         doCheck = false;
+        meta.changelog = "";
       });
     };
   };
@@ -45,6 +47,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "pathspec"
     "packaging"
     "PyYAML"
+    "python-dateutil"
     "six"
     "termcolor"
     "urllib3"
@@ -63,6 +66,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     requests
     semantic-version
     setuptools
+    six
     tabulate
     termcolor
     wcwidth
