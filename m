From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: 2.8 -> 2.9
Date: Wed, 30 Dec 2026 06:47:42 +0000
Message-ID: <607469.rc5095164824@nixpkgs.nixlore.dev>
In-Reply-To: <607469.patch.18ac34dabaca@nixpkgs.nixlore.dev>
References: <607469@nixpkgs.nixlore.dev> <607469.patch.18ac34dabaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607469#discussion_r5095164824
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230064742.GbnMMsH1SbdfKksxv0Gdp63FraqY5-2Zv21dUTOQqJQ@z>

> diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
> @@ -50,6 +50,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> +  postPatch = ''

Nit: move this to between `src` and `nativeBuildInputs`.
