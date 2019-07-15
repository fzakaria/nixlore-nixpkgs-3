From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: fix assertion
Date: Mon, 15 Jul 2019 18:39:15 +0000
Message-ID: <64387.rc303578788@nixpkgs.nixlore.dev>
In-Reply-To: <64387.patch.c5c02b9b65ca@nixpkgs.nixlore.dev>
References: <64387@nixpkgs.nixlore.dev> <64387.patch.c5c02b9b65ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64387#discussion_r303578788
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -237,8 +237,8 @@ in
>    config = mkIf cfg.enable {
>      assertions = [
>        {
> -        assertion = cfg.rootpwFile != null || cfg.rootpw != null;
> -        message = "Either services.openldap.rootpw or services.openldap.rootpwFile must be set";
> +        assertion = cfg.configDir != null || cfg.rootpwFile != null || cfg.rootpw != null;

Can be written as `cfg.configDir == null -> cfg.rootpwFile != null || cfg.rootpw != null` for more clarity, but that's completely not important.
