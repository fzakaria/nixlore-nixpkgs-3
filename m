From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.5.2 -> 2.8.0
Date: Fri, 01 Jan 2027 16:40:01 +0000
Message-ID: <604466.rc5117674385@nixpkgs.nixlore.dev>
In-Reply-To: <604466.rc5111404708@nixpkgs.nixlore.dev>
References: <604466@nixpkgs.nixlore.dev> <604466.rc5111404708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604466#discussion_r5117674385
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
> @@ -15,16 +15,16 @@ let
>      ;
>  in
>  
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "nitrokey-app2";

If the `pname` gets changed we should also add an [warnAlias](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix)
