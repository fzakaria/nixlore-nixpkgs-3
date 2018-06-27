From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix iscsi storage support
Date: Wed, 27 Jun 2018 14:24:12 +0000
Message-ID: <42643.rc198514646@nixpkgs.nixlore.dev>
In-Reply-To: <42643.patch.3f9d96863774@nixpkgs.nixlore.dev>
References: <42643@nixpkgs.nixlore.dev> <42643.patch.3f9d96863774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42643#discussion_r198514646
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -93,6 +93,8 @@ in stdenv.mkDerivation rec {
>      "sysconfdir=$(out)/var/lib"
>    ];
>  
> +  binPath = [ iptables iproute pmutils numad numactl bridge-utils dmidecode dnsmasq ebtables ] ++ optionals enableIscsi [ openiscsi ];

Like this?

Edit: It might be worth noting, that I (obviously) did not come up with this myself. Some other packages also do this, like [this](https://github.com/NixOS/nixpkgs/blob/4c7d07c85c099883b28b61b32da665d7e1323488/pkgs/applications/misc/keepass/default.nix#L83) or [that](https://github.com/NixOS/nixpkgs/blob/556e060d7689e97bc90c3702a953fcaad5185fb7/pkgs/applications/video/dvdstyler/default.nix#L41). Maybe they should be fixed, as well.
