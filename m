From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] dub: Fix package build
Date: Tue, 15 Jan 2019 20:59:36 +0000
Message-ID: <53940.rc248060205@nixpkgs.nixlore.dev>
In-Reply-To: <53940.rc248052567@nixpkgs.nixlore.dev>
References: <53940@nixpkgs.nixlore.dev> <53940.rc248052567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53940#discussion_r248060205
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -24,6 +24,15 @@ let
>      postPatch = ''
>          substituteInPlace test/fetchzip.sh \
>              --replace "dub remove" "\"${dubvar}\" remove"
> +
> +        substituteInPlace test/interactive-remove.sh \

>I must say though that I don't see the necessity to change the commit

No problem.

What do you mean by branch is dying off?
