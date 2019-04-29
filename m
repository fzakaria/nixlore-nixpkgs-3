From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kexec: don't clobber existing kexec-loaded kernel
Date: Mon, 29 Apr 2019 17:25:43 +0000
Message-ID: <60237.rc279460012@nixpkgs.nixlore.dev>
In-Reply-To: <60237.rc279274267@nixpkgs.nixlore.dev>
References: <60237@nixpkgs.nixlore.dev> <60237.rc279274267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60237#discussion_r279460012
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kexec.nix b/nixos/modules/system/boot/kexec.nix
> @@ -13,6 +13,9 @@
>          path = [ pkgs.kexectools ];
>          script =
>            ''
> +            # Don't load the current system profile if we already have a kernel loaded
> +            [[ 1 = "$(</sys/kernel/kexec_loaded)" ]] && exit

Where to?
