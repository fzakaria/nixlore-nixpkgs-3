From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev: change error message if RUN entry is not executable
Date: Fri, 21 Jun 2019 15:57:57 +0000
Message-ID: <63609.rc296296746@nixpkgs.nixlore.dev>
In-Reply-To: <63609.patch.b40a38fe8a12@nixpkgs.nixlore.dev>
References: <63609@nixpkgs.nixlore.dev> <63609.patch.b40a38fe8a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63609#discussion_r296296746
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -85,7 +85,7 @@ let
>        for i in $import_progs $run_progs; do
>          if [[ ! -x $i ]]; then
>            echo "FAIL"
> -          echo "$i is called in udev rules but not installed by udev"
> +          echo "$i is called in udev rules but is not executable"

I think it could be either so something like ```is called in udev rules but does not exist or is not executable```
