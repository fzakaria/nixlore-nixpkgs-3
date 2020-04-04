From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 04 Apr 2020 18:27:57 +0000
Message-ID: <84146.rc403501044@nixpkgs.nixlore.dev>
In-Reply-To: <84146.patch.82db5a5e7b78@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev> <84146.patch.82db5a5e7b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#discussion_r403501044
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -20,13 +20,19 @@ let
> [...]
> +  statementsSql = pkgs.writeText "statements.sql" cfg.statements;
> +
>  in
>  
>  {
> +  imports = [
> +    (mkRemovedOptionModule [ "services" "postgresql" "ensureDatabases" ] "`services.postgresql.ensureDatabases` often create systems which are not reproducible, working against the general Nix philosophy. If you require this functionality please use `services.postgresql.statements` after careful consideration.")
> +    (mkRemovedOptionModule [ "services" "postgresl" "ensureUsers" ] "`services.postgresql.ensureUsers` often create systems which are not reproducible, working against the general Nix philosophy. If you require this functionality please use `services.postgresql.statements` after careful consideration.")

(nitpick) should be multiline.

Apart from that, it might be helpful to provide some links to either the original discussion or the release notes (after they're written, of course).
