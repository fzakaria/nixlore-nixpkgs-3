From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Thu, 30 Jul 2026 16:48:23 +0000
Message-ID: <537239.rc3684606662@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3684606662
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260730164823.LQX1S10bFXxh_PG_vjSf-SDAOGx-tPbTfga4ewpqzis@z>

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,84 @@
> [...]
> +  config,
> +  lib,
> +  ...
> +}:
> +
> +let
> +  cfg = config.programs.jujutsu;
> +  format = pkgs.formats.toml { };

Not a blocker nor an intentional nitpick but I think naming variables less ambiguously is preferred, e.g., `tomlFormat`.
