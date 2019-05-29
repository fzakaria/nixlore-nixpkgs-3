From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bepasty: Kind of modernize the module
Date: Wed, 29 May 2019 16:50:59 +0000
Message-ID: <61883.rc288667665@nixpkgs.nixlore.dev>
In-Reply-To: <61883.rc287572540@nixpkgs.nixlore.dev>
References: <61883@nixpkgs.nixlore.dev> <61883.rc287572540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61883#discussion_r288667665
X-GitHub-Login: dasJ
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

No worries, `DynamicUser` also enables `PrivateTmp`
