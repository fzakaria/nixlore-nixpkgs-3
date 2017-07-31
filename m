From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Mon, 31 Jul 2017 15:21:08 +0000
Message-ID: <27105.rc130383603@nixpkgs.nixlore.dev>
In-Reply-To: <27105.rc130336033@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.rc130336033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r130383603
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -188,11 +214,23 @@ in
> [...]
> +              userLocalHosts = optionalString
> +                ( builtins.hasAttr "127.0.0.1" cfg.hosts )
> +                ( concatStringsSep " " ( remove "localhost" cfg.hosts."127.0.0.1" ));
> +              userLocalHosts6 = optionalString
> +                ( builtins.hasAttr "::1" cfg.hosts )
> +                ( concatStringsSep " " ( remove "localhost" cfg.hosts."::1" ));
> +              otherHosts = allToString ( removeAttrs cfg.hosts [ "127.0.0.1" "::1" ]);
> +              maybeFQDN = optionalString ( cfg.fqdn != null ) cfg.fqdn;

> we can still provide our own merge function instead of the default one.

This. Although I have no idea how to implement it.

> mapping canonical hostnames to IP addresses.

This is good too. Current implementation misses check that no alias mapped to two different IP addresses, but this way it can be done trivially.

In my mind, it looks like this:
```Nix
{
  networking.hosts.aliases = {
    "foo.example.com" = "127.0.0.2";
    "bar.example.com" = "127.0.0.2";
  };
  networking.hosts.canonical = {
    "foobar.example.com" = "127.0.0.2";
  };
}
```
which will emit `127.0.0.2 foobar.example.com foo.example.com bar.example.com`.
