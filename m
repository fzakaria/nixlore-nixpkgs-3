From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Fri, 09 Nov 2018 09:31:57 +0000
Message-ID: <49499.rc232189338@nixpkgs.nixlore.dev>
In-Reply-To: <49499.rc229997977@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev> <49499.rc229997977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#discussion_r232189338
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

@Mic92 I would prefer not to append `$PATH`, as that includes the user current PATH setting. None of the update scripts I have found on the repository does that. It is better to list every needed binary path explicitly.
