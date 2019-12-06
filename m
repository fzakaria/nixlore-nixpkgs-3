From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Fri, 06 Dec 2019 16:57:11 +0000
Message-ID: <74927.rc354932405@nixpkgs.nixlore.dev>
In-Reply-To: <74927.rc354920363@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev> <74927.rc354920363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#discussion_r354932405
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

I agree, it would be best to simply the PR and just force the use of the sqlite backend for now. That way version 1.13 can already be used, and once people truly want to start different backends, proper attention can be put into it to make sure they are actually completely supported, like in the backup script and maybe other parts.
