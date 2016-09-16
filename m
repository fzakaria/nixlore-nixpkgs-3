From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix for python environment
Date: Fri, 16 Sep 2016 15:27:58 +0000
Message-ID: <18667.patch.19edeece0950@nixpkgs.nixlore.dev>
In-Reply-To: <18667@nixpkgs.nixlore.dev>
References: <18667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18667/commits/19edeece095024fd81191cfa08910ddc06c767a7
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, buildbot does not start up properly.
---
 pkgs/development/interpreters/python/wrap.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index f4b63b826403..67861a890af6 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -65,7 +65,8 @@ wrapPythonProgramsIn() {
                 # above. The script will set PYTHONPATH and PATH variables.!
                 # (see pkgs/build-support/setup-hooks/make-wrapper.sh)
                 local -a wrap_args=("$f"
-                                 --prefix PATH ':' "$program_PATH")
+                                    --prefix PYTHONPATH ':' "$program_PYTHONPATH"
+                                    --prefix PATH ':' "$program_PATH")
 
                 # Add any additional arguments provided by makeWrapperArgs
                 # argument to buildPythonPackage.
