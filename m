From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: replace the dbPassword option with dbPasswordFile
Date: Wed, 22 Mar 2017 20:20:30 +0000
Message-ID: <24146.rc107521182@nixpkgs.nixlore.dev>
In-Reply-To: <24146.rc107480256@nixpkgs.nixlore.dev>
References: <24146@nixpkgs.nixlore.dev> <24146.rc107480256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24146#discussion_r107521182
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/wordpress.nix b/nixos/modules/services/web-servers/apache-httpd/wordpress.nix
> @@ -137,9 +137,33 @@ in
> [...]
> +        recommended to use the $dbPasswordFile option since that gives you control over
> +        the security of the password. $dbPasswordFile also takes precedence over $dbPassword.
> +      '';
>        example = "wordpress";
>      };
> +    dbPasswordFile = mkOption {
> +      type = types.str;
> +      default = toString (pkgs.writeTextFile {

@globin note that wordpress is not mentioned in the manual.

@LnL7 `wordpress.nix` is not a traditional NixOS module and doesn't have a `config` attribute. It should be used as:

```nix
{ 
  services.httpd.extraSubservices = [
    { serviceType = "wordpress";
      dbName = "...";
      themes = [];
      plugins = [];
    }
  ];
}
```

So there's no need and no place to use `mkDefault`.
