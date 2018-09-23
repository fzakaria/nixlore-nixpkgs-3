From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Sun, 23 Sep 2018 14:14:08 +0000
Message-ID: <47159.rc219700304@nixpkgs.nixlore.dev>
In-Reply-To: <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r219700304
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,411 @@
> [...]
> +        "opcache.enable_cli" = "1";
> +        "opcache.interned_strings_buffer" = "8";
> +        "opcache.max_accelerated_files" = "10000";
> +        "opcache.memory_consumption" = "128";
> +        "opcache.revalidate_freq" = "1";
> +        "opcache.fast_shutdown" = "1";
> +        "openssl.cafile" = "/etc/ssl/certs/ca-certificates.crt";
> +        "sendmail_path" = "/var/setuid-wrappers/sendmail -t -i";

This should be `/run/wrappers/bin/sendmail -t -i`, `/var/setuid-wrappers/sendmail` doesn't exist here anymore.
