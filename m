From: "Manuel Mendez" <708570+mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] j2cli: fix missing dependency on setuptools
Date: Thu, 02 Apr 2020 19:35:27 +0000
Message-ID: <84128.patch.5920cb5faeb9@nixpkgs.nixlore.dev>
In-Reply-To: <84128@nixpkgs.nixlore.dev>
References: <84128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84128/commits/5920cb5faeb9a5809016ad05662007633639adf3
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was getting

```
...
    import pkg_resources
ImportError: No module named pkg_resources
```
---
 pkgs/development/python-modules/j2cli/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/j2cli/default.nix b/pkgs/development/python-modules/j2cli/default.nix
index 98725ca4767e..c06c0b036290 100644
--- a/pkgs/development/python-modules/j2cli/default.nix
+++ b/pkgs/development/python-modules/j2cli/default.nix
@@ -4,6 +4,7 @@
 , nose
 , jinja2
 , pyyaml
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -16,7 +17,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ nose ];
-  propagatedBuildInputs = [ jinja2 pyyaml ];
+  propagatedBuildInputs = [ jinja2 pyyaml setuptools ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/kolypto/j2cli";
