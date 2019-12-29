From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagios: various improvements
Date: Sun, 29 Dec 2019 22:47:26 +0000
Message-ID: <76551.rc361876873@nixpkgs.nixlore.dev>
In-Reply-To: <76551.patch.be25e45fc866@nixpkgs.nixlore.dev>
References: <76551@nixpkgs.nixlore.dev> <76551.patch.be25e45fc866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76551#discussion_r361876873
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/nagios.nix b/nixos/modules/services/monitoring/nagios.nix
> @@ -77,10 +84,13 @@ in
>      (mkRemovedOptionModule [ "services" "nagios" "urlPath" ] "The urlPath option has been removed as it is hard coded to /nagios in the nagios package.")
>    ];
>  
> +  meta.maintainers = with lib.maintainers; [ symphorien ];
> +
>    options = {
>      services.nagios = {
>        enable = mkOption {

Is it not possible to use `mkEnableOption` here?
