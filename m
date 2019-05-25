From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bepasty: Kind of modernize the module
Date: Sat, 25 May 2019 19:20:03 +0000
Message-ID: <61883.rc287572635@nixpkgs.nixlore.dev>
In-Reply-To: <61883.rc287572540@nixpkgs.nixlore.dev>
References: <61883@nixpkgs.nixlore.dev> <61883.rc287572540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61883#discussion_r287572635
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bepasty.nix b/nixos/modules/services/misc/bepasty.nix
> @@ -136,48 +128,50 @@ in
>                extraLibs = [ bepasty gevent ];
>              };
>            in {
> -            BEPASTY_CONFIG = "${server.workDir}/bepasty-${name}.conf";
> +            BEPASTY_CONFIG = "/tmp/bepasty.conf";

You seem to have removed `PrivateTmp= enabled`. If you add that again, it might work as you intended.
