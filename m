From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools: split raw and cooked images
Date: Tue, 17 Dec 2019 18:38:33 +0000
Message-ID: <75810.rc358960746@nixpkgs.nixlore.dev>
In-Reply-To: <75810.patch.8b04b2b6281b@nixpkgs.nixlore.dev>
References: <75810@nixpkgs.nixlore.dev> <75810.patch.8b04b2b6281b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75810#discussion_r358960746
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -679,14 +692,38 @@ rec {
> [...]
>          };
>        result = runCommand "docker-image-${baseName}.tar.gz" {
> +        nativeBuildInputs = [ pigz coreutils ];
> +        passthru.buildArgs = args;
> +        passthru.layer = layer;
> +        passthru.raw = result_raw;
> +        passthru.contentsList = let
> +          contentsList = if builtins.isList contents then contents else [ contents ];

the lib has a function that does the same thing:
```suggestion
          contentsList = lib.toList contents;
```
