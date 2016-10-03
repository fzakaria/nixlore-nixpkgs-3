From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] dunst service: init [wip, stalled]
Date: Mon, 03 Oct 2016 19:10:07 +0000
Message-ID: <19183.rc81618786@nixpkgs.nixlore.dev>
In-Reply-To: <19183.rc81508144@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev> <19183.rc81508144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183#discussion_r81618786
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dunst.nix b/nixos/tests/dunst.nix
> @@ -0,0 +1,25 @@
> [...]
> +            maintainers = [ matthiasbeyer ];
> +        };
> +
> +        nodes = {
> +            dunst = { config, pkgs, ... }: {
> +                services.xserver.enable = true;
> +                services.dunst.enable   = true;
> +                environment.systemPackages = [ pkgs.libnotify ];

Yes, but not the test (which uses `notify-send`)
