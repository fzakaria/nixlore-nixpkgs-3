From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_unicode-paracode:_Don=E2=80=99t_check_Python_metada?= =?utf-8?q?ta?=
Date: Sun, 27 Dec 2026 05:28:14 +0000
Message-ID: <607925.patch.8e3855e645e8@nixpkgs.nixlore.dev>
In-Reply-To: <607925@nixpkgs.nixlore.dev>
References: <607925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607925/commits/8e3855e645e85828d5063fe31d133834019c0205
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/un/unicode-paracode/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
index ffd7de1ce02d..411c189c1e98 100644
--- a/pkgs/by-name/un/unicode-paracode/package.nix
+++ b/pkgs/by-name/un/unicode-paracode/package.nix
@@ -44,6 +44,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     runHook postCheck
   '';
 
+  dontCheckPythonMetadata = true; # Python package name is unicode
+
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
