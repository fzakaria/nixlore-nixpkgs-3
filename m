From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hplip: update version to 3.19.6, fix `hpcups` segfault, enable udev rule file
Date: Mon, 15 Jul 2019 15:13:27 +0000
Message-ID: <64722.rc303489265@nixpkgs.nixlore.dev>
In-Reply-To: <64722.rc303443684@nixpkgs.nixlore.dev>
References: <64722@nixpkgs.nixlore.dev> <64722.rc303443684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64722#discussion_r303489265
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/3.16.11.nix b/pkgs/misc/drivers/hplip/3.16.11.nix
> @@ -142,8 +142,6 @@ pythonPackages.buildPythonApplication {
>  
>      mkdir -p $out/etc/sane.d/dll.d
>      mv $out/etc/sane.d/dll.conf $out/etc/sane.d/dll.d/hpaio.conf
> -
> -    rm $out/etc/udev/rules.d/56-hpmud.rules

Currently I'm simply adding `pkgs.hplipWithPlugins` to `config.services.udev.packages`.
