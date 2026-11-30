From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Mon, 30 Nov 2026 22:19:44 +0000
Message-ID: <594930.rc4746330896@nixpkgs.nixlore.dev>
In-Reply-To: <594930.patch.01fc2f5db747@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.patch.01fc2f5db747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4746330896
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130221944.oRct74B-trSM4FEYukMUpGprk4E8Pjw0Snrv2Zhej34@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
>    # test dependencies
>    pytestCheckHook,
>    faker,
> +  trustme,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {

Please split out modernization like the migration to `finalAttrs` to a separate commit.
