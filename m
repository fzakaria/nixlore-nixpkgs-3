From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 16:02:25 +0000
Message-ID: <42134.rc196134113@nixpkgs.nixlore.dev>
In-Reply-To: <42134.rc196128301@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.rc196128301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196134113
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journaldriver.nix b/nixos/modules/services/logging/journaldriver.nix
> @@ -0,0 +1,117 @@
> [...]
> +        Whether to enable journaldriver to forward journald logs to
> +        Stackdriver Logging.
> +      '';
> +    };
> +
> +    logLevel = mkOption {
> +      type = types.string;
> +      default = "info";

The values aren't constrained by an enum in this case, Rust's logging library accepts pretty complex configuration via this environment variable (for example one could enable trace logging for the HTTP client used within while not touching the log-level of the rest of the service).
