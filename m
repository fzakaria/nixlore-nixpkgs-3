From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: added option addExtraHosts
Date: Sun, 18 Dec 2016 10:39:11 +0000
Message-ID: <21249.rc92938458@nixpkgs.nixlore.dev>
In-Reply-To: <21249.patch.925de43a8148@nixpkgs.nixlore.dev>
References: <21249@nixpkgs.nixlore.dev> <21249.patch.925de43a8148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21249#discussion_r92938458
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -19,18 +19,35 @@ let
> [...]
> +    # Generate a builder that produces an output usable as a Nix string value
> +    ''
> +      exec >$out
> +      echo \'\'
> +      ${concatStringsSep "\n" (mapAttrsToList (k: v:
> +          optionalString (v.hostname != "")
> +            "echo $(${pkgs.cjdns}/bin/publictoip6 ${v.publicKey}) ${v.hostname}")
> +          (cfg.ETHInterface.connectTo // cfg.UDPInterface.connectTo))}

I find the following a little bit more readable:

```
optionalString (v.hostname != "") ''
  echo $(${pkgs.cjdns}/bin/publictoip6 ${v.publicKey}) ${v.hostname}
'')
```
