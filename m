From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 09:51:19 +0000
Message-ID: <66346.rc312408060@nixpkgs.nixlore.dev>
In-Reply-To: <66346.rc312343579@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.rc312343579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312408060
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
> @@ -138,7 +138,7 @@ in {
>        };
>  
>        configFile = mkOption {
> -        type = types.string;
> +        type = types.str;

I'm not sure about switching to `types.path` for config files, because this has different behavior when the path is unquoted:
```nix
{
  configFile = /var/lib/foo.conf;
}
```

With `types.str` it will be set to `"/var/lib/foo.conf"`, a runtime path, whereas with `types.path` the file will be imported into the store and then that path is used, which can be unsafe if you have passwords stored in the file
