From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fancontrol: add test etc from #70933
Date: Tue, 29 Oct 2019 07:39:48 +0000
Message-ID: <72065.rc339925537@nixpkgs.nixlore.dev>
In-Reply-To: <72065.patch.5829a0ad9f5b@nixpkgs.nixlore.dev>
References: <72065@nixpkgs.nixlore.dev> <72065.patch.5829a0ad9f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72065#discussion_r339925537
X-GitHub-Login: markuskowa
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

Since this is only a dummy and the test only tests if the `fancontrol` scripts can be executed one could even make the config shorter?
