From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/build-support/trivial-builders: add runCommandLocal
Date: Tue, 03 Dec 2019 17:40:02 +0000
Message-ID: <74642.rc353324894@nixpkgs.nixlore.dev>
In-Reply-To: <74642.patch.4c527d107f5f@nixpkgs.nixlore.dev>
References: <74642@nixpkgs.nixlore.dev> <74642.patch.4c527d107f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74642#discussion_r353324894
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -2,11 +2,17 @@
> [...]
>        passAsFile = [ "buildCommand" ];
> -    } // env);
> +    }
> +    // env
> +    // (if runLocal then {
> +          preferLocalBuild = true;
> +          allowSubstitutes = false;
> +       } else {})

I feel like this should be the other way around, such that `env` can override `preferLocalBuild`. Also could use `optionalAttrs runLocal { ... }` here
