From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 15:40:00 +0000
Message-ID: <42134.rc196126019@nixpkgs.nixlore.dev>
In-Reply-To: <42134.patch.59e5aabee6b3@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.patch.59e5aabee6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196126019
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journaldriver.nix b/nixos/modules/services/logging/journaldriver.nix
> @@ -0,0 +1,117 @@
> [...]
> +        set on GCP instances.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.extraUsers.journaldriver = {
> +      isSystemUser = true;

Why is this set to `true`?
