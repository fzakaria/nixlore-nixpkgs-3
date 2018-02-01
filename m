From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome3: switch to updateScript
Date: Thu, 01 Feb 2018 17:48:10 +0000
Message-ID: <33086.rc165435116@nixpkgs.nixlore.dev>
In-Reply-To: <33086.patch.cc1d6fcbcb83@nixpkgs.nixlore.dev>
References: <33086@nixpkgs.nixlore.dev> <33086.patch.cc1d6fcbcb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33086#discussion_r165435116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/update.nix b/pkgs/desktops/gnome-3/update.nix
> @@ -0,0 +1,10 @@
> +{ lib, writeScript, python3, common-updater-scripts, coreutils, gnugrep, gnused }:
> +{ packageName, attrPath ? packageName, versionPolicy ? "odd-unstable" }:
> +
> +let
> +  python = python3.withPackages (p: [ p.requests ]);
> +in writeScript "update-${packageName}" ''
> +PATH=${lib.makeBinPath [ common-updater-scripts coreutils gnugrep gnused python ]}
> +latest_tag=$(python "${./find-latest-version.py}" "${packageName}" "${versionPolicy}" "stable")

I would like to make the stability configurable but, for some reason, I cannot make `update.nix` accept arbitrary arguments:
```ShellSession
$ nix-instantiate -E 'args@{foo, ...}: builtins.trace args {}' --arg foo 5 --arg bar 6
trace: { foo = <CODE>; }
```
