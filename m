From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-fortisslvpn: create the local state directory
Date: Thu, 17 Oct 2019 22:02:06 +0000
Message-ID: <71298.rc336247015@nixpkgs.nixlore.dev>
In-Reply-To: <71298.patch.a37b9636f75a@nixpkgs.nixlore.dev>
References: <71298@nixpkgs.nixlore.dev> <71298.patch.a37b9636f75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71298#discussion_r336247015
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/fortisslvpn/default.nix b/pkgs/tools/networking/network-manager/fortisslvpn/default.nix
> @@ -27,10 +27,14 @@ in stdenv.mkDerivation {
> [...]
> -    "--localstatedir=/tmp"
> +    "--localstatedir=/var"
>      "--enable-absolute-paths"
>    ];
>  
> +  # the installer only create an empty directory in localstatedir, so
> +  # we can drop it
> +  installFlags = [ "localstatedir=." ];

can $TMPDIR be used?
