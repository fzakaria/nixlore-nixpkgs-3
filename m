From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome3: switch to updateScript
Date: Thu, 01 Mar 2018 02:10:22 +0000
Message-ID: <33086.rc171446223@nixpkgs.nixlore.dev>
In-Reply-To: <33086.patch.cc1d6fcbcb83@nixpkgs.nixlore.dev>
References: <33086@nixpkgs.nixlore.dev> <33086.patch.cc1d6fcbcb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33086#discussion_r171446223
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/update.nix b/pkgs/desktops/gnome-3/update.nix
> @@ -0,0 +1,11 @@
> [...]
> +{ packageName, attrPath ? packageName, versionPolicy ? "odd-unstable" }:
> +
> +let
> +  python = python3.withPackages (p: [ p.requests ]);
> +in writeScript "update-${packageName}" ''
> +  set -o errexit
> +  PATH=${lib.makeBinPath [ common-updater-scripts coreutils gnugrep gnused python ]}
> +  latest_tag=$(python "${./find-latest-version.py}" "${packageName}" "${versionPolicy}" "stable")

I do not see an easy way to make the stability configurable from `maintainers/scripts/update.nix`. I guess I will just have to change it manually when working on unstable branch.
