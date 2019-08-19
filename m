From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Mon, 19 Aug 2019 07:14:23 +0000
Message-ID: <66856.rc315065596@nixpkgs.nixlore.dev>
In-Reply-To: <66856.patch.72c8ed038946@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.patch.72c8ed038946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r315065596
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -831,6 +831,7 @@ in
>          [Sleep]
>        '';
>  
> +      "tmpfiles.d/lvm2.conf".source = "${pkgs.lvm2}/lib/tmpfiles.d/lvm2.conf";

It would be nice if `systemd.packages` could do this automatically.
