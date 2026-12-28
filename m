From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_022/100]_dput-ng:_Don=E2=80=99t_check_Python_metadata?=
Date: Mon, 28 Dec 2026 00:54:58 +0000
Message-ID: <608285.patch.dac71e6227a2@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/dac71e6227a24760544af0ba9618016e46b6971a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/dp/dput-ng/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dp/dput-ng/package.nix b/pkgs/by-name/dp/dput-ng/package.nix
index 7913b31915e0..23b1296a5a20 100644
--- a/pkgs/by-name/dp/dput-ng/package.nix
+++ b/pkgs/by-name/dp/dput-ng/package.nix
@@ -53,6 +53,8 @@ python3.pkgs.buildPythonApplication {
   # Requires running dpkg
   disabledTestPaths = [ "tests/test_upload.py" ];
 
+  dontCheckPythonMetadata = true; # Python package name is dput
+
   passthru.updateScript = nix-update-script {
     # Debian's tagging scheme is the bane of my existence.
     # Essentially: all tags from 1.40 onwards start with `debian/`,
