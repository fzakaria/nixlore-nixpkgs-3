From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: fix assertion
Date: Mon, 15 Jul 2019 18:51:01 +0000
Message-ID: <64387.rc303583580@nixpkgs.nixlore.dev>
In-Reply-To: <64387.rc303578788@nixpkgs.nixlore.dev>
References: <64387@nixpkgs.nixlore.dev> <64387.rc303578788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64387#discussion_r303583580
X-GitHub-Login: jameysharp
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

Thanks for reviewing! I think that was how I wrote it originally and I found it more confusing that way. Maybe it's just confusing no matter how it's written. :sweat:
