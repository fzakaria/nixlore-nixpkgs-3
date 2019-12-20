From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Fri, 20 Dec 2019 11:48:38 +0000
Message-ID: <74927.rc360340823@nixpkgs.nixlore.dev>
In-Reply-To: <74927.rc354920363@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev> <74927.rc354920363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#discussion_r360340823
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

There seems to be a bug in the rust package build script because it adds the test flags after `--`, causing them not to be interpreted as flags, so the `--features` argument that it passed to it ends up being ignored. I will make a PR or a bug report for this later. For now it can be disabled by forcibly setting `checkPhase` to the empty string, because `dontCheck` does not seem to exist for rust packages, it has `doCheck` instead, <del>but it seems to be ignored for the `checkPhase`, which is run regardless of what `doCheck` is set too</del>. [Here is a gist](https://gist.github.com/msteen/e126394d9b70d553ca7aca0f3c8eb113) with how I would change the package for now, i.e. no need to change the module file, remove the patch, and update package definition as in the gist, which is the same as you had it without the bit about the databases, since we are defaulting to `sqlite` for now anyway, which does not need any additional packages. I have tested it on my desktop and it seems to work fine as far as I have tested it.
