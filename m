From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 11:41:00 +0000
Message-ID: <21150.rc92797856@nixpkgs.nixlore.dev>
In-Reply-To: <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92797856
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -83,7 +83,7 @@ in
>          # its pid. So wait until it's ready.
>          postStart =
>            ''
> -            while ! ${pkgs.glibc.bin}/sbin/nscd -g -f ${cfg.confFile} > /dev/null; do
> +            while ! ${pkgs.glibc.bin}/sbin/nscd -g -f ${confFile} > /dev/null; do

Same thing about `-f`.
