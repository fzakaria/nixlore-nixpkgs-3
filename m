From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Thu, 13 Jul 2017 18:48:09 +0000
Message-ID: <27336.rc127300017@nixpkgs.nixlore.dev>
In-Reply-To: <27336.patch.30a14204149c@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.patch.30a14204149c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127300017
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -275,17 +277,14 @@ runHook addInputsHook
> [...]
> -            return 0
> -            ;;
> -    esac
> -
> -    eval $var="'${!var} $pkg '"
> +    # Stop if we've already added this one
> +    [[ -z "${varDeref["$pkg"]}" ]] || return 0
> +    varDeref["$pkg"]=1

This is great because it fixes the O(n^2) performance setting up the environment!
