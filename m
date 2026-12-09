From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Wed, 09 Dec 2026 18:05:04 +0000
Message-ID: <597271.rc4861271447@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4861271447
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209180504.OPjAnYlWfS93nnToiBJzZoagKbtfCu-e2KLb65f18r0@z>

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,90 @@
> [...]
>  {
> -  meta.maintainers = [ lib.maintainers.quadradical ];
> +  meta.maintainers = with lib.maintainers; [ rntpts ];
> +
> +  # TODO: drop for 27.11
> +  imports = [
> +    ({ options, ... }: {
> +      options.services.lk-jwt-service.port = lib.mkOption {

Can `lib.mkChangedOptionModule` be used?
