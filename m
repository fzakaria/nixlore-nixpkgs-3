From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to install pipenv on unstable
Date: Mon, 06 May 2019 01:05:57 +0000
Message-ID: <61027.c489479424@nixpkgs.nixlore.dev>
In-Reply-To: <61027@nixpkgs.nixlore.dev>
References: <61027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61027#issuecomment-489479424
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be related to https://github.com/NixOS/nixpkgs/pull/60045. Partially reverting it allows me to install pipenv just fine.

```
diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index f51ce6fcfab..7e0f756845f 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -15,9 +15,9 @@ buildPythonApplication rec {
     flake8
     invoke
     parver
+    pew
     pip
     requests
-    virtualenv
   ];
 
   doCheck = false;
```
