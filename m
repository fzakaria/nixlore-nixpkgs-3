From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify: adapt update script to use vendor sha
Date: Thu, 14 May 2020 22:47:59 +0000
Message-ID: <87849.rc425472443@nixpkgs.nixlore.dev>
In-Reply-To: <87849.patch.5746259af694@nixpkgs.nixlore.dev>
References: <87849@nixpkgs.nixlore.dev> <87849.patch.5746259af694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87849#discussion_r425472443
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/update.sh b/pkgs/servers/gotify/update.sh
> @@ -11,9 +11,9 @@ echo got version $version
>  echo \""${version#v}"\" > "$dirname/version.nix"
>  printf '%s' $(nix-prefetch-git --quiet --rev ${version} https://github.com/gotify/server | jq .sha256) > $dirname/source-sha.nix
>  tput setaf 1
> -echo zeroing modSha256 in $dirname/mod-sha.nix
> +echo zeroing vendorSha256 in $dirname/vendor-sha.nix

By the way, you can also use [nix-prefetch](https://github.com/Mic92/nix-update/blob/master/nix_update/update.py#L53) or [nix-update](https://github.com/Mic92/nix-update) itself for tasks like this.
