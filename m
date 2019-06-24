From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Mon, 24 Jun 2019 21:14:58 +0000
Message-ID: <63634.rc296918583@nixpkgs.nixlore.dev>
In-Reply-To: <63634.rc296843952@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev> <63634.rc296843952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#discussion_r296918583
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -0,0 +1,265 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    services.mysql = mkIf cfg.database.createLocally {
> +      enable = true;
> +      package = mkDefault pkgs.mariadb;
> +      ensureDatabases = [ cfg.database.name ];
> +      ensureUsers = [
> +        { name = cfg.database.user;

I've generally been enforcing this via `assertion` so the user understands that specifying a `database.user` option would have no effect if `database.createLocally` is set. It appears I forgot to copy/paste my usual `assertions` for this module. Revisions to come. Thanks.
