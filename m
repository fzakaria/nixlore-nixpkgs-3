From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spf-engine: relax flit-core build-system
Date: Fri, 01 Jan 2027 22:38:48 +0000
Message-ID: <610331.patch.0df9d09173c2@nixpkgs.nixlore.dev>
In-Reply-To: <610331@nixpkgs.nixlore.dev>
References: <610331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610331/commits/0df9d09173c2fee563b7b7f978066e657ad49ab5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spf-engine/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spf-engine/package.nix b/pkgs/by-name/sp/spf-engine/package.nix
index 6eda69aef652..1f9d650341f0 100644
--- a/pkgs/by-name/sp/spf-engine/package.nix
+++ b/pkgs/by-name/sp/spf-engine/package.nix
@@ -18,6 +18,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.flit-core
   ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = with python3Packages; [
     pyspf
     dnspython
