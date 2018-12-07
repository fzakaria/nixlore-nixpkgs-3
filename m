From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Eliminate layer creation copypasta
Date: Fri, 07 Dec 2018 08:37:50 +0000
Message-ID: <51587.rc239729090@nixpkgs.nixlore.dev>
In-Reply-To: <51587.patch.0a378ff01b8b@nixpkgs.nixlore.dev>
References: <51587@nixpkgs.nixlore.dev> <51587.patch.0a378ff01b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51587#discussion_r239729090
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -188,22 +188,27 @@ rec {
> [...]
>        lowerdir=""
> -      while [[ -n "$parentID" ]]; do
> -        echo "Unpacking layer $parentID"
> -        mkdir -p image/$parentID/layer
> -        tar -C image/$parentID/layer -xpf image/$parentID/layer.tar
> -        rm image/$parentID/layer.tar
> +      extractionID=0
> +      for layerTar in $(cat layer-list); do

```bash
while IFS= read layerTar; do
 # ...
done <layer-list
```
