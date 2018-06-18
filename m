From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 16:05:33 +0000
Message-ID: <42134.rc196135181@nixpkgs.nixlore.dev>
In-Reply-To: <42134.rc196126019@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.rc196126019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196135181
X-GitHub-Login: tazjin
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

As far as I understand the differentiation this is only to indicate that the user account is not used by a human, which results in the UID of the account being allocated in a different range.
