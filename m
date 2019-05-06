From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to install pipenv on unstable
Date: Mon, 06 May 2019 10:47:24 +0000
Message-ID: <61027.c489579081@nixpkgs.nixlore.dev>
In-Reply-To: <61027@nixpkgs.nixlore.dev>
References: <61027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61027#issuecomment-489579081
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, adding virtualenv-clone fixes it for me.
```
diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index f51ce6fcfab..681e0685f80 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -18,6 +18,7 @@ buildPythonApplication rec {
     pip
     requests
     virtualenv
+    virtualenv-clone
   ];
 
   doCheck = false;
```
