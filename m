From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] mk-python-derivation: re-add version as argument to mkDerivation
Date: Thu, 07 Jun 2018 11:24:19 +0000
Message-ID: <41627.patch.33932e373712@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627/commits/33932e3737127552cca6145670e77443406ae384
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 581a26fe69a7..a858eb36672c 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -65,7 +65,7 @@ then throw "${name} not supported for interpreter ${python.executable}"
 else
 
 toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attrs [
-    "disabled" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "pname" "version"
+    "disabled" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "pname"
   ] // {
 
   name = namePrefix + name;
