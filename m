From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx-sso: init at 0.15.1 (+ nixos service/test)
Date: Sat, 26 Jan 2019 20:21:12 +0000
Message-ID: <53002.rc251211507@nixpkgs.nixlore.dev>
In-Reply-To: <53002.patch.43fcfc274d5b@nixpkgs.nixlore.dev>
References: <53002@nixpkgs.nixlore.dev> <53002.patch.43fcfc274d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53002#discussion_r251211507
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pkg = pkgs.nginx-sso;
> +  configYml = pkgs.writeText "nginx-sso.yml" (builtins.toJSON cfg.configuration);
> +in {
> +  options.services.nginx.sso = {
> +    enable = mkEnableOption "nginx-sso service";
> +
> +    configuration = mkOption {
> +      type = types.attrs;

You should use `types.attrsOf types.unspecified` instead. This has a better merging behavior. Still not perfect, but better.
