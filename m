From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Thu, 08 Nov 2018 21:39:01 +0000
Message-ID: <49499.rc232070222@nixpkgs.nixlore.dev>
In-Reply-To: <49499.rc229997977@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev> <49499.rc229997977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#discussion_r232070222
X-GitHub-Login: jtojnar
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

See https://help.github.com/articles/signing-commits/. At least `gnupg` is needed.
