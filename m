From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Thu, 08 Nov 2018 22:21:24 +0000
Message-ID: <49499.rc232082492@nixpkgs.nixlore.dev>
In-Reply-To: <49499.rc229997977@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev> <49499.rc229997977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#discussion_r232082492
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/update.nix b/pkgs/desktops/deepin/update.nix
> @@ -0,0 +1,37 @@
> [...]
> +in
> +
> +writeScript "update-${packageName}" ''
> +  set -o errexit
> +  set -x
> +
> +  # search for the latest version of the package on github
> +  PATH=${lib.makeBinPath [ common-updater-scripts coreutils curl gnugrep jq ]}

It does not look like deepin are using gnupg. Is it used somewhere else at runtime?
