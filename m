From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] NetworkManager fixes
Date: Thu, 11 Jul 2019 15:35:39 +0000
Message-ID: <62956.rc302610448@nixpkgs.nixlore.dev>
In-Reply-To: <62956.patch.48b3e7053424@nixpkgs.nixlore.dev>
References: <62956@nixpkgs.nixlore.dev> <62956.patch.48b3e7053424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62956#discussion_r302610448
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -64,19 +63,19 @@ let
> [...]
> -    ${gnused}/bin/sed '/nameserver /d' /etc/resolv.conf > $tmp
> -    ${gnugrep}/bin/grep 'nameserver ' /etc/resolv.conf | \
> -      ${gnugrep}/bin/grep -vf ${ns (cfg.appendNameservers ++ cfg.insertNameservers)} > $tmp.ns
> -    ${optionalString (cfg.appendNameservers != []) "${coreutils}/bin/cat $tmp $tmp.ns ${ns cfg.appendNameservers} > /etc/resolv.conf"}
> -    ${optionalString (cfg.insertNameservers != []) "${coreutils}/bin/cat $tmp ${ns cfg.insertNameservers} $tmp.ns > /etc/resolv.conf"}
> -    ${coreutils}/bin/rm -f $tmp $tmp.ns
> +    PATH=${with pkgs; makeBinPath [ gnused gnugrep coreutils ]}
> +    tmp=`mktemp`

```suggestion
    tmp=$(mktemp)
```

I don't really like backticks
