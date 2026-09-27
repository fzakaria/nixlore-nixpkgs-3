From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:07:12 +0000
Message-ID: <565378.rc4115634537@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115634537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927140712.biftytl0ITpiZ_OOy-4MQFHHymMefbjDbo-5v3kdkV4@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +      example = "ds4";
> +      description = ''
> +        Group under which to run ds4-server. Only used when `services.ds4.user`
> +        is set.
> +
> +        The group will automatically be created when set to a non-null value.
> +      '';
> +    };

Why are we doing this dance with DynamicUser? Just create a user.
