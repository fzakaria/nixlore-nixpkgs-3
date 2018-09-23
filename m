From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Sun, 23 Sep 2018 14:14:53 +0000
Message-ID: <47159.rc219700323@nixpkgs.nixlore.dev>
In-Reply-To: <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r219700323
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,411 @@
> [...]
> +    opcache.enable = 1
> +  '';
> +  phpOptions = {
> +    upload_max_filesize = cfg.maxUploadSize;
> +    post_max_size = cfg.maxUploadSize;
> +    memory_limit = cfg.maxUploadSize;
> +  } // cfg.phpOptions;
> +  phpOptionsStr = phpOptionsExtensions + (concatStringsSep "\n" (mapAttrsToList (k: v: "${k} = ${v}") phpOptions));

Can you assemble this with `toKeyValue`, as suggested in https://github.com/NixOS/nixpkgs/pull/44994#discussion_r219342415 ?
