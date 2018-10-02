From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ckb-next: from 0.2.9 0 -> 0.3.1
Date: Tue, 02 Oct 2018 16:23:14 +0000
Message-ID: <47597.rc222020420@nixpkgs.nixlore.dev>
In-Reply-To: <47597.patch.4237e140f626@nixpkgs.nixlore.dev>
References: <47597@nixpkgs.nixlore.dev> <47597.patch.4237e140f626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47597#discussion_r222020420
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb/default.nix b/pkgs/tools/misc/ckb/default.nix
> @@ -23,33 +23,33 @@ stdenv.mkDerivation rec {
> [...]
> +    # stop cmake trying to install to /etc
>      ./libs_ckb_next.patch
> -    ./dev_name.patch
> -    #Update udev rules for /dev/input/by-id. remove on next ckb release.
> +
> +    ./dev_name.patch # add correct device alias (mouse vs keyboard)
> +
> +    # ckb's udev rule runs sed on device name for some reason

And this patch reverts that behaviour? Why?
