From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Thu, 08 Nov 2018 18:36:41 +0000
Message-ID: <49499.rc232013037@nixpkgs.nixlore.dev>
In-Reply-To: <49499.rc229997977@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev> <49499.rc229997977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#discussion_r232013037
X-GitHub-Login: romildo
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

@jtojnar As I am not used to GPG signing, could you please be more specific on this? Do you mean that `PATH` is incomplete, and that something like `gnupg` should be added?

Currently the update script works for me.
