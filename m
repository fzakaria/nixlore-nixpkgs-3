From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fancontrol: add test etc from #70933
Date: Sat, 02 Nov 2019 15:05:42 +0000
Message-ID: <72065.rc341814345@nixpkgs.nixlore.dev>
In-Reply-To: <72065.rc339925537@nixpkgs.nixlore.dev>
References: <72065@nixpkgs.nixlore.dev> <72065.rc339925537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72065#discussion_r341814345
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fancontrol.nix b/nixos/tests/fancontrol.nix
> @@ -0,0 +1,25 @@
> +import ./make-test.nix ({ pkgs, ... } : {
> +  name = "fancontrol";
> +
> +  machine =
> +    { ... }:
> +    { hardware.fancontrol.enable = true;
> +      hardware.fancontrol.config = ''

FYI, no, the fancontrol script won't go through any useful/greppable log output without these dummy lines.
