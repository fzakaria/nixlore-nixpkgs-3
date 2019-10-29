From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fancontrol: add test etc from #70933
Date: Tue, 29 Oct 2019 09:37:04 +0000
Message-ID: <72065.rc339971513@nixpkgs.nixlore.dev>
In-Reply-To: <72065.rc339925537@nixpkgs.nixlore.dev>
References: <72065@nixpkgs.nixlore.dev> <72065.rc339925537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72065#discussion_r339971513
X-GitHub-Login: evils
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

this seems to be based directly on the example in the manual, i'm not sure how one would make it smaller (the given config is minimal)
