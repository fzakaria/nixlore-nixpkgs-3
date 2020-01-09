From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fresh-rss: init module
Date: Thu, 09 Jan 2020 16:24:48 +0000
Message-ID: <77354.rc364834699@nixpkgs.nixlore.dev>
In-Reply-To: <77354.rc364686387@nixpkgs.nixlore.dev>
References: <77354@nixpkgs.nixlore.dev> <77354.rc364686387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77354#discussion_r364834699
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fresh-rss.nix b/nixos/modules/services/web-apps/fresh-rss.nix
> @@ -0,0 +1,219 @@
> [...]
> +          '';
> +        };
> +
> +        createLocally = mkOption {
> +          type = types.bool;
> +          default = true;
> +          description = ''
> +            Create the database and database user locally.

```nix
localDB = mkOption {
  type = types.bool;
  default = true;
  description = ''
    Create and use a database on the same machine. This allows authenticating to the db without additional credentials.
    This currently only applies if database type "mysql" is selected.
  '';
};
```
