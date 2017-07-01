From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: fix absolute paths in scope.sh
Date: Sat, 01 Jul 2017 23:55:12 +0000
Message-ID: <27028.patch.b1d79f0ef39f@nixpkgs.nixlore.dev>
In-Reply-To: <27028@nixpkgs.nixlore.dev>
References: <27028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27028/commits/b1d79f0ef39faffee5ade67e806c22c048d4aa77
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ranger/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
index 92e017c3f28f..f378c3529363 100644
--- a/pkgs/applications/misc/ranger/default.nix
+++ b/pkgs/applications/misc/ranger/default.nix
@@ -28,6 +28,9 @@ pythonPackages.buildPythonApplication rec {
   '';
 
   preConfigure = ''
+    substituteInPlace ranger/data/scope.sh \
+      --replace "/bin/echo" "echo"
+
     substituteInPlace ranger/__init__.py \
       --replace "DEFAULT_PAGER = 'less'" "DEFAULT_PAGER = '${stdenv.lib.getBin less}/bin/less'"
 
