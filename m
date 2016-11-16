From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdeWrapper: reduce closure size
Date: Wed, 16 Nov 2016 20:45:10 +0000
Message-ID: <20464.rc88326890@nixpkgs.nixlore.dev>
In-Reply-To: <20464.patch.58811df2725b@nixpkgs.nixlore.dev>
References: <20464@nixpkgs.nixlore.dev> <20464.patch.58811df2725b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20464#discussion_r88326890
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix b/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
> @@ -21,16 +18,36 @@ stdenv.mkDerivation {
>    buildPhase = "true";
>  
>    installPhase = ''
> +    propagated=
> +    for p in $drv $paths; do
> +        findInputs $i propagated propagated-user-env-packages

You use `$i` here when the loop variable is `p`.
