From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: relax flit-core build requirement
Date: Sat, 26 Dec 2026 20:07:59 +0000
Message-ID: <607507.rc5062567657@nixpkgs.nixlore.dev>
In-Reply-To: <607507.patch.661544450763@nixpkgs.nixlore.dev>
References: <607507@nixpkgs.nixlore.dev> <607507.patch.661544450763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607507#discussion_r5062567657
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226200759.AinWiRtXrx6fuTxMK2N56rJpF28oGfjxNsHbaINahbY@z>

> diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
> @@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>        --replace-fail /bin/bash ${lib.getExe bash}
>    '';
>  
> -  build-system = with python3Packages; [ flit-core ];
> +  build-system = with python3Packages; [ flit-core_3 ];

I think is is safe to be replaced by `pythonRelaxBuildSystem = [ "setuptools" ];`
