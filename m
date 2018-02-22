From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: 9 -> 11
Date: Thu, 22 Feb 2018 09:18:53 +0000
Message-ID: <35325.rc169894339@nixpkgs.nixlore.dev>
In-Reply-To: <35325.patch.eb5ad9bb0cb5@nixpkgs.nixlore.dev>
References: <35325@nixpkgs.nixlore.dev> <35325.patch.eb5ad9bb0cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35325#discussion_r169894339
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1047,7 +1047,10 @@ with pkgs;
>  
>    devmem2 = callPackage ../os-specific/linux/devmem2 { };
>  
> -  dbus-broker = callPackage ../os-specific/linux/dbus-broker {};
> +  # dbus-broker needs kernel 4.14+
> +  dbus-broker = callPackage ../os-specific/linux/dbus-broker {
> +    linuxHeaders = linuxHeaders_4_15;

Just delete this line. There is only `linuxHeaders` by now, which is equal to `linuxHeaders_4_15`.
