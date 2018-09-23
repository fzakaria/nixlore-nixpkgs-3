From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Sun, 23 Sep 2018 16:40:18 +0000
Message-ID: <47159.rc219704250@nixpkgs.nixlore.dev>
In-Reply-To: <47159.rc219700304@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.rc219700304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r219704250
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

turns out, this is already set in `nixos/modules/services/web-servers/phpfpm/default.nix`, and support for `mail()` was dropped in the upstream mail library used by nextcloud anyhow - so no need to set it here.

This leaves only `smtp` (connecting to an smtp server) and `sendmail` (nextcloud discovering and calling the `sendmail` binary on it's own) mail sending methods around.

The latter currently seems to fail to detect the `sendmail` binary, I'll have a look into that, but this line can go for sure.
