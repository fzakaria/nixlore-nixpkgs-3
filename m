From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 09 Apr 2020 05:59:15 +0000
Message-ID: <84522.rc405972733@nixpkgs.nixlore.dev>
In-Reply-To: <84522.patch.0d4f35efd4f9@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev> <84522.patch.0d4f35efd4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#discussion_r405972733
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -249,6 +249,11 @@ mapAliases ({
>    links = links2; # added 2016-01-31
>    linux_rpi0 = linux_rpi1;
>    linuxPackages_rpi0 = linuxPackages_rpi1;
> +
> +  # added 2020-04-04
> +  linuxPackages_testing_hardened = throw "linuxPackages_testing_hardened has been removed, please use linuxPackages_latest_hardened";
> +  linux_testing_hardened = throw "linux_testing_hardened has been removed, please use linux_latest_hardened";

We usually put these into `pkgs/top-level/aliases.nix`.
