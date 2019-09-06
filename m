From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Fri, 06 Sep 2019 09:31:10 +0000
Message-ID: <58526.rc321653509@nixpkgs.nixlore.dev>
In-Reply-To: <58526@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#discussion_r321653509
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -59,6 +59,13 @@ let
> [...]
>        ${optionalString (allowInterfaces != null) "allowinterfaces ${toString allowInterfaces}"}
>  
> +      # Immediately fork to background if specified, otherwise wait for IP address to be assigned
> +      ${optionalString (cfg.wait == "background") "background" }
> +      ${optionalString (cfg.wait == "any") "waitip" }
> +      ${optionalString (cfg.wait == "IPv4") "waitip 4" }
> +      ${optionalString (cfg.wait == "IPv6") "waitip 6" }
> +      ${optionalString (cfg.wait == "both") "waitip 4\nwaitip 6" }

You can do this instead:
```nix
''
  ${{
    background = "background";
    any = "waitip";
    IPv4 = "waitip 4";
    IPv6 = "waitip 6";
    both = "waitip 4\nwaitip 6";
  }.${cfg.wait}}
''
```
