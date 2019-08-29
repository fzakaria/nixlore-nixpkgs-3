From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update: meguca, quicktemplate, statik, hydron -> Convert to buildGoModule
Date: Thu, 29 Aug 2019 03:41:00 +0000
Message-ID: <67666.rc318874555@nixpkgs.nixlore.dev>
In-Reply-To: <67666.rc318871435@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev> <67666.rc318871435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666#discussion_r318874555
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -28,68 +28,122 @@ in with lib; {
> [...]
>  
> -    compressTraffic = mkOption {
> -      type = types.bool;
> -      default = false;
> -      description = "Compress all traffic with gzip.";
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "127.0.0.1:8000";

For `listenAddress`?
The default hasn't been changed.
