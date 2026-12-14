From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: restart on failure, bind capability only when needed
Date: Mon, 14 Dec 2026 11:16:36 +0000
Message-ID: <579553.rc4912132299@nixpkgs.nixlore.dev>
In-Reply-To: <579553.rc4515003759@nixpkgs.nixlore.dev>
References: <579553@nixpkgs.nixlore.dev> <579553.rc4515003759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579553#discussion_r4912132299
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -99,6 +99,23 @@ in
> [...]
> +        ]
> +      );
> +      isPrivileged =
> +        address:
> +        let
> +          port = if lib.isString address then builtins.match ".*:([0-9]+)" address else null;
> +        in
> +        port == null || lib.toInt (lib.head port) < 1024;

Sorry i got it backwards. There is still a hypothetical case where this breaks. If a user sets `listen-http = lib.mkForce null` because it defaults to `:80`. Though I am not sure if we should handle this case or not.
