From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Tue, 24 Dec 2019 16:51:24 +0000
Message-ID: <73223.rc361200069@nixpkgs.nixlore.dev>
In-Reply-To: <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r361200069
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -149,20 +146,25 @@ in {
>    imports = [
>      (mkRemovedOptionModule [ "services" "phpfpm" "poolConfigs" ] "Use services.phpfpm.pools instead.")
>      (mkRemovedOptionModule [ "services" "phpfpm" "phpIni" ] "")
> -  ];
> +    (mkRemovedOptionModule [ "services" "phpfpm" "listen" ] "Reference the read-only option config.services.phpfpm.pools.<name>.socket to access the path of your socket.")

missing
`];`
