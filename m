From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules sks-keyserver and pgpkeyserver-lite web frontend
Date: Tue, 01 Aug 2017 20:52:10 +0000
Message-ID: <27515.rc130724835@nixpkgs.nixlore.dev>
In-Reply-To: <27515.patch.0d5eeb935b2b@nixpkgs.nixlore.dev>
References: <27515@nixpkgs.nixlore.dev> <27515.patch.0d5eeb935b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27515#discussion_r130724835
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
> @@ -0,0 +1,84 @@
> [...]
> +    systemd.services = let
> +      hkpAddress = "'" + (builtins.concatStringsSep " " cfg.hkpAddress) + "'" ;
> +      hkpPort = builtins.toString cfg.hkpPort;
> +      home = config.users.users.sks.home;
> +      user = config.users.users.sks.name;
> +    in {
> +      sks-keyserver = {
> +        wants = [ "sks-init.service" ];

oops, this and the following line are leftover from a previous attempt.
