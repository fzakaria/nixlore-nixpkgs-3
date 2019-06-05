From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Wed, 05 Jun 2019 10:19:11 +0000
Message-ID: <60500.rc290671247@nixpkgs.nixlore.dev>
In-Reply-To: <60500.rc290329372@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev> <60500.rc290329372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#discussion_r290671247
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
> @@ -0,0 +1,770 @@
> [...]
> +      log.format = mkParam types.str ''
> +        Log format to use.
> +      '';
> +    };
> +
> +    gcloudtrace = {
> +
> +      gcloudtrace.project = mkParam types.str ''

The outer `gcloudtrace` is just so we can share these parameters with multiple services. A user will set these options using something like:
`services.thanos.query.gcloudtrace.project = ...` or
`services.thanos.store.gcloudtrace.project = ...`
