From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Thu, 20 Sep 2018 22:55:21 +0000
Message-ID: <44994.rc219342415@nixpkgs.nixlore.dev>
In-Reply-To: <44994.rc219340985@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev> <44994.rc219340985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#discussion_r219342415
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,371 @@
> [...]
> +    opcache.enable = 1
> +  '';
> +  phpOptions = {
> +    upload_max_filesize = cfg.maxUploadSize;
> +    post_max_size = cfg.maxUploadSize;
> +    memory_limit = cfg.maxUploadSize;
> +  } // cfg.phpOptions;
> +  phpOptionsStr = phpOptionsExtensions + (concatStringsSep "\n" (mapAttrsToList (k: v: "k = v") phpOptions));

toKeyValue in lib/generators.nix might help.
