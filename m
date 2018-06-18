From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 17:33:58 +0000
Message-ID: <42134.rc196162518@nixpkgs.nixlore.dev>
In-Reply-To: <42134.patch.59e5aabee6b3@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.patch.59e5aabee6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196162518
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journaldriver.nix b/nixos/modules/services/logging/journaldriver.nix
> @@ -0,0 +1,112 @@
> [...]
> +      description = ''
> +        Whether to enable journaldriver to forward journald logs to
> +        Stackdriver Logging.
> +      '';
> +    };
> +
> +    logLevel = mkOption {
> +      type        = types.string;

Almost missed this: The type should be `types.str` instead: https://github.com/NixOS/nixpkgs/blob/7296c261f782ae525bdaf2a8c885e0d2c0f640e1/lib/types.nix#L203-L205

The same for all other options that use `types.string` except `applicationCredentials`, which should be changed to a path: `types.path`.
