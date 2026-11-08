From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 11:52:47 +0000
Message-ID: <543034.rc4506109550@nixpkgs.nixlore.dev>
In-Reply-To: <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4506109550
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108115247.Fk7536eb1gs1ojdCUX-FQraY8AwGVAX0cF5WcoCk5BE@z>

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,140 @@
> [...]
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.networking.isponsorblocktv;
> +  systemd-run = lib.getExe' pkgs.systemd "systemd-run";
> +  isponsorblocktv-pkg = lib.getExe cfg.package;
> +  isponsorblocktv-setup = ''

Nice one for adding the setup script!

It would be nice to add documentation explaining when/how to use it. I need to think where the best place for it would be but adding it somewhere would be useful, especially if we don't expect users of the module to read the source code to figure out how it works
