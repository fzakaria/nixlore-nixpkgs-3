From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Wed, 03 Apr 2019 12:45:36 +0000
Message-ID: <56719.rc271723118@nixpkgs.nixlore.dev>
In-Reply-To: <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r271723118
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,97 @@
> [...]
> +in
> +
> +{
> +  options = {
> +    services.miniflux = {
> +      enable = mkEnableOption "miniflux";
> +
> +      listenAddress = mkOption {

looking at miniflux documentation, why not use this alone to set `LISTEN_ADDR` (host and port combined)? We'd also support listening on a file socket.
