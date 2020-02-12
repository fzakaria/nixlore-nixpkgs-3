From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Wed, 12 Feb 2020 16:09:40 +0000
Message-ID: <79925.rc378352426@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc378323116@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc378323116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r378352426
X-GitHub-Login: zimbatm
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

The service is just a process that does everything in memory. It can run as a unprivileged user and doesn't require disk storage.
