From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Mon, 24 Jun 2019 17:57:16 +0000
Message-ID: <63634.rc296843952@nixpkgs.nixlore.dev>
In-Reply-To: <63634.patch.3bd03d2c0aa4@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev> <63634.patch.3bd03d2c0aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#discussion_r296843952
X-GitHub-Login: JohnAZoidberg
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

Doesn't it have to be

```suggestion
        { name = user;
```

if we use socket authentication?
