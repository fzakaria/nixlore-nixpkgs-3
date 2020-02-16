From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Sun, 16 Feb 2020 14:11:43 +0000
Message-ID: <79925.rc379906189@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc378323116@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc378323116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r379906189
X-GitHub-Login: mrkkrp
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

I put it in `systemd.user.services` instead of `systemd.services`. This is how things like redshift are run, let me know if it's not good enough.
