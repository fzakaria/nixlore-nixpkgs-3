From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] ssh-mitm: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:44 +0000
Message-ID: <604439.patch.2f9f12b5f53f@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/2f9f12b5f53f91fa9a21cf008ea347b438be1016
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-mitm/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-mitm/package.nix b/pkgs/by-name/ss/ssh-mitm/package.nix
index 08d2533316d9..fa07789b2036 100644
--- a/pkgs/by-name/ss/ssh-mitm/package.nix
+++ b/pkgs/by-name/ss/ssh-mitm/package.nix
@@ -18,10 +18,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-ABzAXnyG77oCW6gzw67OJ/Amw7EHWM82Tsk+D6fFtpU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.32.0" "hatchling"
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   pythonRelaxDeps = [ "paramiko" ];
 
