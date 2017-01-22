From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] DNS related changes
Date: Sun, 22 Jan 2017 21:39:29 +0000
Message-ID: <21999.rc97234881@nixpkgs.nixlore.dev>
In-Reply-To: <21999.rc97234612@nixpkgs.nixlore.dev>
References: <21999@nixpkgs.nixlore.dev> <21999.rc97234612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21999#discussion_r97234881
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
> @@ -0,0 +1,145 @@
> [...]
> +      example = { eth = "127.0.0.1:5353"; };
> +      default = {};
> +      description = ''
> +        DNS zones to be forwarded to other servers.
> +      '';
> +    };
> +
> +    extraConfig = mkOption {

From https://tools.ietf.org/html/rfc6761  section #6.1 Domain Name Reservation Considerations for Private Addresses

Some usual local address reverse zones should be provided  :

~~~
       ...                  Instead, caching DNS servers SHOULD, by
default, generate immediate (positive or negative) responses for
all such queries.  This is to avoid unnecessary load on the root
name servers and other name servers.
~~~
