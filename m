From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Thu, 17 Oct 2019 09:44:53 +0000
Message-ID: <70352.rc335909939@nixpkgs.nixlore.dev>
In-Reply-To: <70352.r303130455@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.r303130455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r335909939
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16519,6 +16519,19 @@ in
>  
>    systemd = callPackage ../os-specific/linux/systemd {
>      utillinux = utillinuxMinimal; # break the cyclic dependency
> +    dbus = dbus.override { systemd = null; }; # break the cyclic dependency

We don't seem to be using dbus inside systemd directly.
