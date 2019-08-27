From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Tue, 27 Aug 2019 19:37:52 +0000
Message-ID: <64738.rc318260643@nixpkgs.nixlore.dev>
In-Reply-To: <64738.r280423884@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.r280423884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r318260643
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/magnetico.nix b/nixos/modules/services/networking/magnetico.nix
> @@ -0,0 +1,211 @@
> [...]
> +
> +    assertions =
> +    [
> +      {
> +        assertion = cfg.web.credentialsFile != null -> cfg.credentials == { };
> +        message = ''
> +          The options services.magnetico.web.credentialsFile and
> +          services.magnetico.web.credentials are mutually exclusives.

Then the assertion should be `cfg.web.credentialsFile != null || cfg.credentials != {}`
