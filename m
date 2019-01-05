From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos vdr: introduce option enableLirc
Date: Sat, 05 Jan 2019 13:29:27 +0000
Message-ID: <52943.rc245477993@nixpkgs.nixlore.dev>
In-Reply-To: <52943.rc245476287@nixpkgs.nixlore.dev>
References: <52943@nixpkgs.nixlore.dev> <52943.rc245476287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52943#discussion_r245477993
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -43,14 +42,15 @@ in {
>      # Note: LIRC executables raises a warning, if lirc_options.conf do not exists
>      environment.etc."lirc/lirc_options.conf".text = cfg.options;
>  
> +    passthru.lirc.socket = "/run/lirc/lircd";

Nice solution. I tested your changes and works fine.
