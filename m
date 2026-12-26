From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: relax flit-core build requirement
Date: Sat, 26 Dec 2026 20:35:07 +0000
Message-ID: <607507.rc5062675627@nixpkgs.nixlore.dev>
In-Reply-To: <607507.rc5062567657@nixpkgs.nixlore.dev>
References: <607507@nixpkgs.nixlore.dev> <607507.rc5062567657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607507#discussion_r5062675627
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
> @@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>        --replace-fail /bin/bash ${lib.getExe bash}
>    '';
>  
> -  build-system = with python3Packages; [ flit-core ];
> +  build-system = with python3Packages; [ flit-core_3 ];

nice hook, didn't know about it. updated, thanks!
