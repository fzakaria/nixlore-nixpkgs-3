From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic init at 1.6.1
Date: Sun, 02 Jul 2017 10:56:07 +0000
Message-ID: <26584.rc125180006@nixpkgs.nixlore.dev>
In-Reply-To: <26584.patch.e33c7fa4c126@nixpkgs.nixlore.dev>
References: <26584@nixpkgs.nixlore.dev> <26584.patch.e33c7fa4c126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26584#discussion_r125180006
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackmagic/helper.sh b/pkgs/development/tools/misc/blackmagic/helper.sh
> @@ -0,0 +1,52 @@
> [...]
> +
> +################################################################################
> +# And now all of the platforms:
> +cd src
> +
> +for platform in platforms/*/Makefile.inc; do
> +  # shellcheck disable=SC2046
> +  probe=$(basename $(dirname "$platform"))

`probe=$(basename "$(dirname "$platform")")`
