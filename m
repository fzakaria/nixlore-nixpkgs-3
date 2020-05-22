From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 22 May 2020 16:47:25 +0000
Message-ID: <76542.rc429351702@nixpkgs.nixlore.dev>
In-Reply-To: <76542.patch.234d95a6fc75@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev> <76542.patch.234d95a6fc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#discussion_r429351702
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -161,22 +156,30 @@ in
> [...]
>  
> +    # These entries are required for "hostname -f" and to resolve both the
> +    # hostname and FQDN correctly:
>      networking.hosts = {
> -      "127.0.0.1" = [ "localhost" ];
> -    } // optionalAttrs (cfg.hostName != "") {
> -      "127.0.1.1" = [ cfg.hostName ];
> +      "127.0.0.1" = localhostHostname;

This is `127.0.0.2` inside `nss-myhostname`.
