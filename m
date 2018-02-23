From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Fri, 23 Feb 2018 03:32:12 +0000
Message-ID: <34028.rc170159352@nixpkgs.nixlore.dev>
In-Reply-To: <34028.rc165255437@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.rc165255437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r170159352
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -13,17 +14,22 @@ let
>    phpExecutionUnit = "phpfpm-${pool}";
>    databaseService = "mysql.service";
>  
> +  fqdn =
> +    let
> +      join = hostName: domain: hostName + optionalString (domain != null) ".${domain}";
> +     in join config.networking.hostName config.networking.domain;
> +

Aha! It was an error on my end:
```
  services.nginx = let
    hostname = config.networking.hostName;
    tld = config.networking.domain;
  in
  {
    enable = true;
    virtualHosts = {
      "${hostname}" = {  # here's the error, no tld splicing in
        forceSSL = true;
        enableACME = true;
        serverAliases = [ "www.${hostname}" ];
        locations."/" = {
          root = "${nginxRootPath}";
        };
      };
    };
  };
```
Apologies.
