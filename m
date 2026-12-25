From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwdsphinx: fix build
Date: Fri, 25 Dec 2026 18:13:31 +0000
Message-ID: <607328.patch.a7c605089e82@nixpkgs.nixlore.dev>
In-Reply-To: <607328@nixpkgs.nixlore.dev>
References: <607328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607328/commits/a7c605089e8216399df8261449a43d7941b3259f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pw/pwdsphinx/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pw/pwdsphinx/package.nix b/pkgs/by-name/pw/pwdsphinx/package.nix
index d3d9bc1dfac3..4e60c277df7f 100644
--- a/pkgs/by-name/pw/pwdsphinx/package.nix
+++ b/pkgs/by-name/pw/pwdsphinx/package.nix
@@ -21,7 +21,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace ./setup.py \
-      --replace-fail 'zxcvbn-python' 'zxcvbn'
+      --replace-fail 'zxcvbn-python' 'zxcvbn' \
+      --replace-fail "version = '2.0.3'" "version = '${finalAttrs.version}'"
   '';
 
   build-system = [ python3Packages.setuptools ];
