From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: Include bash & zsh completion support
Date: Fri, 23 Nov 2018 11:33:18 +0000
Message-ID: <49668.rc235914890@nixpkgs.nixlore.dev>
In-Reply-To: <49668.patch.79924a83133d@nixpkgs.nixlore.dev>
References: <49668@nixpkgs.nixlore.dev> <49668.patch.79924a83133d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49668#discussion_r235914890
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/stern/default.nix b/pkgs/applications/networking/cluster/stern/default.nix
> @@ -15,11 +15,18 @@ buildGoPackage rec {
> [...]
> -   meta = with lib; {
> -      description      = "Multi pod and container log tailing for Kubernetes";
> -      homepage         = "https://github.com/wercker/stern";
> -      license          = licenses.asl20;
> -      maintainers      = with maintainers; [ mbode ];
> -      platforms        = platforms.unix;
> -    };
> +  postInstall = ''

In the cross compiling case we could use the the output of `buildPackages.stern`.
However the fix for the meantime would be also:

```nix
postInstall = optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
  mkdir -p $bin/share/bash-completion/completions
  $bin/bin/stern --completion bash > $bin/share/bash-completion/completions/stern
  mkdir -p $bin/share/zsh/site-functions
  $bin/bin/stern --completion zsh > $bin/share/zsh/site-functions/_stern
'';
```
