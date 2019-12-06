From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Fri, 06 Dec 2019 16:32:43 +0000
Message-ID: <74927.rc354920363@nixpkgs.nixlore.dev>
In-Reply-To: <74927.patch.d611666dad9a@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev> <74927.patch.d611666dad9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#discussion_r354920363
X-GitHub-Login: Ma27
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

I personally think that this is pretty misleading. When I see allowed values e.g. in a man-page, I'd expect all of them to work. So we should either update the description accordingly or (preferably) leave out `mysql` and `postgresql` for now.
