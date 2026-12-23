From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:50:48 +0000
Message-ID: <606534.rc5035715266@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035715266
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223165048.XflkG0Bf4gzGSZPDf7qLSAQQNXXHNcG8BX-RJN62ZWE@z>

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -130,40 +104,62 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
> +
>      # As providers must be configured through the nixos module, there is no gain
>      # if Music Assistant tries to enable some of them without the proper dependencies.
>      ./disable-default-provider.diff
>    ];
>  
>    postPatch = ''
> +    models_version=$(grep -oP '"music-assistant-models==\K[^"]+' pyproject.toml)

To avoid falling out of sync in the future since that package is for music-assistant.
