From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Thu, 19 Dec 2019 15:09:55 +0000
Message-ID: <74927.rc359909111@nixpkgs.nixlore.dev>
In-Reply-To: <74927.rc354920363@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev> <74927.rc354920363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#discussion_r359909111
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -23,10 +23,21 @@ let
> [...]
> +  supportedBackupBackends = [ "sqlite" ];
> +  bitwarden_rs = pkgs.bitwarden_rs.override { inherit (cfg) dbBackend; };
>  in {
>    options.services.bitwarden_rs = with types; {
>      enable = mkEnableOption "bitwarden_rs";
>  
> +    dbBackend = mkOption {
> +      type = enum [ "sqlite" "mysql" "postgresql" ];

I shall test the the changes once I am home, but I would prefer the files to be changed to not include the other databases and not make sqlite optional, but required, since for now we make it the required backend until further testing / requests are made.
