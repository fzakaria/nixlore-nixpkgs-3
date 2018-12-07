From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Eliminate layer creation copypasta
Date: Fri, 07 Dec 2018 08:52:53 +0000
Message-ID: <51587.rc239732638@nixpkgs.nixlore.dev>
In-Reply-To: <51587.patch.0a378ff01b8b@nixpkgs.nixlore.dev>
References: <51587@nixpkgs.nixlore.dev> <51587.patch.0a378ff01b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51587#discussion_r239732638
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -742,17 +720,23 @@ rec {
> [...]
>  
> +        # Add the new layer ID to the beginning of the layer list
> +        (
> +          # originally this used `sed -i "1i$layerID" layer-list`, but
> +          # would fail if layer-list was completely empty.
> +          echo "$layerID/layer.tar"
> +          cat layer-list
> +        ) | ${pkgs.moreutils}/bin/sponge layer-list

That would break in the cross-compiling case.
Better to use:

```bash
(
 echo "$layerID/layer.tar"
 cat layer-list
) > layer-list-new
mv layer-list-new layer-list
```

This also removes the dependency on moreutils while having the same amount of external commands.
