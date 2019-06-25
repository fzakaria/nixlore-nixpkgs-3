From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Tue, 25 Jun 2019 07:11:07 +0000
Message-ID: <63634.rc297036738@nixpkgs.nixlore.dev>
In-Reply-To: <63634.patch.3bd03d2c0aa4@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev> <63634.patch.3bd03d2c0aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#discussion_r297036738
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -0,0 +1,303 @@
> [...]
> +        type = types.str;
> +        default = "moodle";
> +        description = "Database name.";
> +      };
> +
> +      user = mkOption {
> +        type = types.str;
> +        default = "moodle";

Do you want to default it to this, to make it more obvious that it defaults to the same user as the one running moodle?
Or at least if `database.createLocally` is set.

```suggestion
        default = user;
```
