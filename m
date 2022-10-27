From: "9glenda" <9glenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Thu, 27 Oct 2022 19:41:05 +0000
Message-ID: <82131.rc1007298900@nixpkgs.nixlore.dev>
In-Reply-To: <82131.patch.0afe9d1f7043@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.patch.0afe9d1f7043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r1007298900
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
> @@ -0,0 +1,900 @@
> [...]
> +      cp $boot_mk/Makefile.boot* $out/share/mk
> +      replaced_mk=$out/share/mk.orig
> +      mkdir $replaced_mk
> +      mv $out/share/mk/bsd.{lib,prog}.mk $replaced_mk
> +      for m in bsd.{lib,prog}.mk; do
> +        cp $boot_mk/$m $out/share/mk
> +        substituteInPlace $out/share/mk/$m --replace '../../../share/mk' '../mk.orig'
> +      done

Generally you should double quote (`"`) variables to prevent word splitting and globbing
