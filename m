From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Eliminate layer creation copypasta
Date: Sun, 09 Dec 2018 23:26:04 +0000
Message-ID: <51587.rc240059047@nixpkgs.nixlore.dev>
In-Reply-To: <51587.rc239734582@nixpkgs.nixlore.dev>
References: <51587@nixpkgs.nixlore.dev> <51587.rc239734582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51587#discussion_r240059047
X-GitHub-Login: roberth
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

This is an improvement, but if performance is a concern, this should probably be rewritten in a 'real' language that doesn't need to start processes to perform non-trivial operations.
