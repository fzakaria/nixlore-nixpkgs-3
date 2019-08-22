From: "Sean Coates" <sean@seancoates.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sam-cli: avoid hard-coded requests version (use the nix package version)
Date: Thu, 22 Aug 2019 19:04:13 +0000
Message-ID: <67286.patch.a1fbd5fe0774@nixpkgs.nixlore.dev>
In-Reply-To: <67286@nixpkgs.nixlore.dev>
References: <67286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67286/commits/a1fbd5fe077420a1d841acfc7082c151c2bf96ca
X-GitHub-Login: scoates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/aws-sam-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 0e511271e1c1..1f2f77866e7d 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -56,7 +56,7 @@ buildPythonApplication rec {
   ];
 
   postPatch = ''
-    substituteInPlace requirements/base.txt --replace "requests==2.20.1" "requests==2.22.0"
+    substituteInPlace requirements/base.txt --replace "requests==2.20.1" "requests==${requests.version}"
     substituteInPlace requirements/base.txt --replace "six~=1.11.0" "six~=1.12.0"
     substituteInPlace requirements/base.txt --replace "PyYAML~=3.12" "PyYAML~=5.1"
   '';
