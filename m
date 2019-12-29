From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagios: various improvements
Date: Sun, 29 Dec 2019 23:54:59 +0000
Message-ID: <76551.rc361879803@nixpkgs.nixlore.dev>
In-Reply-To: <76551.rc361876873@nixpkgs.nixlore.dev>
References: <76551@nixpkgs.nixlore.dev> <76551.rc361876873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76551#discussion_r361879803
X-GitHub-Login: aanderse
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

Yeah that is nice to do.
