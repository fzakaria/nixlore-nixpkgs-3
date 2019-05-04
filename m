From: "Mathieu Boespflug" <m@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkchecker: fix bad interaction with python3
Date: Sat, 04 May 2019 17:14:34 +0000
Message-ID: <60929.patch.a7a75a1b490f@nixpkgs.nixlore.dev>
In-Reply-To: <60929@nixpkgs.nixlore.dev>
References: <60929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60929/commits/a7a75a1b490fe221ba18ff6425a044fa917733ff
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, `nix-shell -p linkchecker python3` would lead to a broken
`python3` command. That's because Python 2 packages would pollute the
environment and confuse the interpreter. `linkchecker` has propagated
build inputs. So the solution is to use `pythonPath` instead, to avoid
the pollution.
---
 pkgs/tools/networking/linkchecker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
index 6e13d7fb94cb..acc6893d0cd5 100644
--- a/pkgs/tools/networking/linkchecker/default.nix
+++ b/pkgs/tools/networking/linkchecker/default.nix
@@ -19,7 +19,7 @@ python2Packages.buildPythonApplication rec {
   version = "9.3.1";
 
   nativeBuildInputs = [ gettext ];
-  propagatedBuildInputs = (with python2Packages; [ 
+  pythonPath = (with python2Packages; [
     requests
   ]) ++ [ gettext ];
 
