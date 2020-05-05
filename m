From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Tue, 05 May 2020 16:22:16 +0000
Message-ID: <84985.rc420238110@nixpkgs.nixlore.dev>
In-Reply-To: <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev> <84985.patch.e78bfb53f36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#discussion_r420238110
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,11 +383,38 @@ stdenv.mkDerivation ({
> [...]
> +            fi
> +          fi
> +        done
>        done
> -    done
> +    }
> +
> +    makeDynamicLinks

Doesn't need to be a function, you can just inline it here
