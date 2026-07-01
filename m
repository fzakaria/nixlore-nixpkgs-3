From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Wed, 01 Jul 2026 00:31:04 +0000
Message-ID: <537239.rc3502568053@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3502568053
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260701003104.zX7vPnC7zluW_HWwGrDBXtyQBqzSdN-9rwttRG-Gfbg@z>

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,67 @@
> [...]
> +          ui.default-command = mkOption {
> +            type = with lib.types; (nullOr (either str (listOf str)));
> +            example = "[\"log\", \"--reversed\"]";
> +            description = "The default subcommand to run";
> +          };
> +
> +          revset-aliases."immutable_heads()" = mkOption {
> +            type = with lib.types; nullOr str;

Same as above.
