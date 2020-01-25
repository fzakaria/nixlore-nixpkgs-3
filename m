From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #78426 from Mic92/tmpfiles
Date: Sat, 25 Jan 2020 12:24:59 +0000
Message-ID: <78426.rc370930863@nixpkgs.nixlore.dev>
In-Reply-To: <78426.rc370749553@nixpkgs.nixlore.dev>
References: <78426@nixpkgs.nixlore.dev> <78426.rc370749553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78426#discussion_r370930863
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -869,11 +869,15 @@ in
>        "sysctl.d/50-coredump.conf".source = "${systemd}/example/sysctl.d/50-coredump.conf";
>        "sysctl.d/50-default.conf".source = "${systemd}/example/sysctl.d/50-default.conf";
>  
> +      "tmpfiles.d/home.conf".source = "${systemd}/example/tmpfiles.d/home.conf";
>        "tmpfiles.d/journal-nocow.conf".source = "${systemd}/example/tmpfiles.d/journal-nocow.conf";
> +      "tmpfiles.d/portables.conf".source = "${systemd}/example/tmpfiles.d/portables.conf";

Note that portabled doesn't even work on nixos currently. It crashes somewhere deep in systemd .
