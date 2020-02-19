From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Wed, 19 Feb 2020 16:22:25 +0000
Message-ID: <79925.rc381385230@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc378323116@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc378323116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r381385230
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-store-gcs-proxy.nix b/nixos/modules/services/networking/nix-store-gcs-proxy.nix
> @@ -0,0 +1,52 @@
> [...]
> +    '';
> +  };
> +
> +  config.systemd.services = mapProxies (name: cfg: {
> +    "nix-store-gcs-proxy-${name}" = {
> +      description = "A HTTP nix store that proxies requests to Google Storage";
> +      wantedBy = ["multi-user.target"];
> +      serviceConfig = {

That is the entirely wrong location. That would add it to every user that logs into the system and not as (one) system service.

A good example is the spacecookie service.
