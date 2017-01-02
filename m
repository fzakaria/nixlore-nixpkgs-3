From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Flatten nested kdeWrappers
Date: Mon, 02 Jan 2017 19:28:46 +0000
Message-ID: <21466.rc94341301@nixpkgs.nixlore.dev>
In-Reply-To: <21466.patch.e90844269352@nixpkgs.nixlore.dev>
References: <21466@nixpkgs.nixlore.dev> <21466.patch.e90844269352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21466#discussion_r94341301
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kile/frameworks.nix b/pkgs/applications/editors/kile/frameworks.nix
> @@ -60,8 +60,9 @@ let
>        };
>      };
>  in
> -kdeWrapper unwrapped
> +kdeWrapper
>  {
> +  unwrapped = [ unwrapped ];

Please make `kdeWrapper` able to accept a list of derivations *or* a single derivation as `unwrapped` so that we may simply do `inherit unwrapped;` here.
