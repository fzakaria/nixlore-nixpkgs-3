From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trueseeing: relax flit-core build system
Date: Fri, 01 Jan 2027 22:43:25 +0000
Message-ID: <610338.patch.07eb3f4f84d7@nixpkgs.nixlore.dev>
In-Reply-To: <610338@nixpkgs.nixlore.dev>
References: <610338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610338/commits/07eb3f4f84d78b54f4b367a9a28b518457789a67
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trueseeing/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/trueseeing/package.nix b/pkgs/by-name/tr/trueseeing/package.nix
index f68af833030f..cc1407e8645b 100644
--- a/pkgs/by-name/tr/trueseeing/package.nix
+++ b/pkgs/by-name/tr/trueseeing/package.nix
@@ -20,6 +20,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     flit-core
   ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   pythonRelaxDeps = true;
 
   dependencies = with python3.pkgs; [
