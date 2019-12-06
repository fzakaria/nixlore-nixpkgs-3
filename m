From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildImageWithNixDb: export USER
Date: Fri, 06 Dec 2019 08:00:10 +0000
Message-ID: <74959.rc354703669@nixpkgs.nixlore.dev>
In-Reply-To: <74959.patch.52d41fb64889@nixpkgs.nixlore.dev>
References: <74959@nixpkgs.nixlore.dev> <74959.patch.52d41fb64889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74959#discussion_r354703669
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -845,6 +845,7 @@ rec {
>          echo "         be better to only have one layer that contains a nix store."
>  
>          export NIX_REMOTE=local?root=$PWD
> +        export USER=root

```suggestion
        # A user is required by nix
        # https://github.com/NixOS/nix/blob/9348f9291e5d9e4ba3c4347ea1b235640f54fd79/src/libutil/util.cc#L478
        export USER=nobody
```
