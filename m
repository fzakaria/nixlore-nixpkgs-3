From: "Felix Biggs" <8948653+biggs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update python.section.md
Date: Tue, 19 Mar 2019 00:02:28 +0000
Message-ID: <57883.patch.f3090000286d@nixpkgs.nixlore.dev>
In-Reply-To: <57883@nixpkgs.nixlore.dev>
References: <57883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57883/commits/f3090000286db99ac31d98166c3a7a3027fa3249
X-GitHub-Login: biggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug in the number of braces fixed and syntax cleared up.
---
 doc/languages-frameworks/python.section.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 1c9f9fdebe42..852483aa7444 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -188,6 +188,7 @@ building Python libraries is `buildPythonPackage`. Let's see how we can build th
 ```nix
 { lib, buildPythonPackage, fetchPypi }:
 
+let
   toolz = buildPythonPackage rec {
     pname = "toolz";
     version = "0.7.4";
@@ -206,7 +207,7 @@ building Python libraries is `buildPythonPackage`. Let's see how we can build th
       maintainers = with maintainers; [ fridh ];
     };
   };
-}
+in toolz
 ```
 
 What happens here? The function `buildPythonPackage` is called and as argument
