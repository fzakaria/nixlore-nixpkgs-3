From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: fix "bash: Argument list too long" error (release-19.09)
Date: Tue, 18 Feb 2020 20:19:06 +0000
Message-ID: <80420.rc380912526@nixpkgs.nixlore.dev>
In-Reply-To: <80420.rc380912269@nixpkgs.nixlore.dev>
References: <80420@nixpkgs.nixlore.dev> <80420.rc380912269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80420#discussion_r380912526
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -234,11 +234,14 @@ rec {
> [...]
> +          inherit preferLocalBuild allowSubstitutes;
> +          passAsFile = [ "paths" ];
> +        }; # pass the defaults
>      in runCommand name args
>        ''
>          mkdir -p $out
> -        for i in $paths; do
> +        for i in $(cat $pathsPath); do

Better would be:
```suggestion
        cat $pathsPath | while read i; do
```
