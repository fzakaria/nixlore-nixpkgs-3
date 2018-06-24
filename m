From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autorandr: make default target in systemd service configurable
Date: Sun, 24 Jun 2018 10:57:42 +0000
Message-ID: <42398.rc197636249@nixpkgs.nixlore.dev>
In-Reply-To: <42398.patch.8325996621a2@nixpkgs.nixlore.dev>
References: <42398@nixpkgs.nixlore.dev> <42398.patch.8325996621a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42398#discussion_r197636249
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
> @@ -28,7 +38,15 @@ in {
>        wantedBy = [ "sleep.target" ];
>      };
>  
> +    nixpkgs.overlays = mkIf (cfg.defaultTarget != null) [

Why an overlay and not a local package override?
