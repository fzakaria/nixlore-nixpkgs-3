From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nox: use propagatedBuildInputs instead of pythonPath
Date: Thu, 03 Sep 2015 10:18:28 +0000
Message-ID: <9633.patch.3637b50cd5ad@nixpkgs.nixlore.dev>
In-Reply-To: <9633@nixpkgs.nixlore.dev>
References: <9633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9633/commits/3637b50cd5ade916529ee116b300e804c49abae8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, when accessing Nox via Python, the dependencies will be
available.
---
 pkgs/tools/package-management/nox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nox/default.nix b/pkgs/tools/package-management/nox/default.nix
index 2930e6fdce23..92edd915ad79 100644
--- a/pkgs/tools/package-management/nox/default.nix
+++ b/pkgs/tools/package-management/nox/default.nix
@@ -12,7 +12,7 @@ pythonPackages.buildPythonPackage rec {
 
   buildInputs = [ pythonPackages.pbr ];
 
-  pythonPath = with pythonPackages; [
+  propagatedBuildInputs = with pythonPackages; [
       dogpile_cache
       click
       requests2
