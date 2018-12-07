From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Eliminate layer creation copypasta
Date: Fri, 07 Dec 2018 09:00:04 +0000
Message-ID: <51587.rc239734582@nixpkgs.nixlore.dev>
In-Reply-To: <51587.patch.0a378ff01b8b@nixpkgs.nixlore.dev>
References: <51587@nixpkgs.nixlore.dev> <51587.patch.0a378ff01b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51587#discussion_r239734582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -673,6 +646,9 @@ rec {
>          if [[ -n "$fromImage" ]]; then
>            echo "Unpacking base image..."
>            tar -C image -xpf "$fromImage"
> +
> +          cat ./image/manifest.json  | jq -r '.[0].Layers | .[]' > layer-list

There are several cases of `cat file |` over the whole file, that could become:
```suggestion
         jq < ./image/manifest.json -r '.[0].Layers  | .[]' > layer-list
```
