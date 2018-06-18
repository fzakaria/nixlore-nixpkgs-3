From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 16:59:24 +0000
Message-ID: <42134.rc196152157@nixpkgs.nixlore.dev>
In-Reply-To: <42134.rc196126019@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.rc196126019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196152157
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

Update:

This configuration seems to work without specifying a user at all:

```
      serviceConfig = {
        Restart        = "always";
        DynamicUser    = true;
        StateDirectory = "journaldriver";

        # This group is required for accessing journald.
        SupplementaryGroups = "systemd-journal";
      };
```
