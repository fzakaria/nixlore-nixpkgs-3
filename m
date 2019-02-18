From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Mon, 18 Feb 2019 01:45:55 +0000
Message-ID: <55936.rc257538062@nixpkgs.nixlore.dev>
In-Reply-To: <55936.patch.085751b63b4a@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev> <55936.patch.085751b63b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#discussion_r257538062
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -0,0 +1,219 @@
> [...]
> +  cfg = config.services.snapserver;
> +
> +  # Using types.nullOr to inherit upstream defaults.
> +  sampleFormat = mkOption {
> +    type = with types; nullOr str;
> +    default = null;
> +    description = ''
> +      Default sample format.

An example would be nice (with `example = ...`), also for `codec`, `streamHost`, `streamBuffer`, `type`, `buffer`
