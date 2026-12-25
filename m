From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwdsphinx: fix build
Date: Fri, 25 Dec 2026 18:13:31 +0000
Message-ID: <607328.patch.f0ba96d916d6@nixpkgs.nixlore.dev>
In-Reply-To: <607328@nixpkgs.nixlore.dev>
References: <607328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607328/commits/f0ba96d916d6a26c80d4d1daf4a6025442ae7823
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pw/pwdsphinx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pw/pwdsphinx/package.nix b/pkgs/by-name/pw/pwdsphinx/package.nix
index d3d9bc1dfac3..21084315a358 100644
--- a/pkgs/by-name/pw/pwdsphinx/package.nix
+++ b/pkgs/by-name/pw/pwdsphinx/package.nix
@@ -40,6 +40,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
     pandoc
+    python3Packages.pyprojectVersionPatchHook
   ];
 
   postInstall = ''
