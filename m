From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: change pname to ranger-fm to fix build
Date: Sun, 27 Dec 2026 18:28:56 +0000
Message-ID: <607165.rc5067824720@nixpkgs.nixlore.dev>
In-Reply-To: <607165.patch.c1fe22e7caa9@nixpkgs.nixlore.dev>
References: <607165@nixpkgs.nixlore.dev> <607165.patch.c1fe22e7caa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607165#discussion_r5067824720
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
> @@ -18,7 +18,7 @@
>  }:
>  
>  python3Packages.buildPythonApplication {
> -  pname = "ranger";
> +  pname = "ranger-fm";

Please don't do that.
pname and attribute name should correspond and other distros call it ranger: https://repology.org/project/ranger
Use `dontCheckPythonMetadata`.
