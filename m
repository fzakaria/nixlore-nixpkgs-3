From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 16:36:50 +0000
Message-ID: <42134.rc196145149@nixpkgs.nixlore.dev>
In-Reply-To: <42134.rc196126019@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.rc196126019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196145149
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

The comment at the top of `ids.nix` sounds to me like the preferred way is to not hardcode an ID unless necessary.

It may be possible to use the `DynamicUser=` option in systemd. Journaldriver needs to have a persistent file to store its cursor position in, this should be possible to achieve with `StateDirectory=` in systemd - it's not obvious how to grant the dynamic user membership in the journal access group though.
