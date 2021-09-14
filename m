From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP]: initialRamdisk: Use systemd for initrd's /init
Date: Tue, 14 Sep 2021 12:12:27 +0000
Message-ID: <74842.rc708204209@nixpkgs.nixlore.dev>
In-Reply-To: <74842.patch.f65ee12925d1@nixpkgs.nixlore.dev>
References: <74842@nixpkgs.nixlore.dev> <74842.patch.f65ee12925d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74842#discussion_r708204209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -170,14 +189,17 @@ let
> [...]
> +          nuke-refs -e $out -e ${busybox} $i
>          fi
>        done
>  
> -      find $out/bin -type f | while read i; do
> +      find $out/bin $out/lib -type f | while read i; do
> +        case $i in
> +          $out/lib/ld*.so.?) continue;;

A default that nothing should happen would be a good idea.
