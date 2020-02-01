From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking-interfaces: change preferTempAddress to allow disabling temp addresses
Date: Sat, 01 Feb 2020 10:13:59 +0000
Message-ID: <78843.rc373771809@nixpkgs.nixlore.dev>
In-Reply-To: <78843.patch.2485e6399e17@nixpkgs.nixlore.dev>
References: <78843@nixpkgs.nixlore.dev> <78843.patch.2485e6399e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78843#discussion_r373771809
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -973,8 +999,12 @@ in
> [...]
>      } // listToAttrs (flip concatMap (filter (i: i.proxyARP) interfaces)
>          (i: forEach [ "4" "6" ] (v: nameValuePair "net.ipv${v}.conf.${replaceChars ["."] ["/"] i.name}.proxy_arp" true)))
> -      // listToAttrs (forEach (filter (i: i.preferTempAddress) interfaces)
> -        (i: nameValuePair "net.ipv6.conf.${replaceChars ["."] ["/"] i.name}.use_tempaddr" 2));
> +      // listToAttrs (forEach interfaces
> +        (i: let
> +          opt = i.tempAddress;
> +          val = if opt == "disabled" then 0 else

`{disabled = 0; enabled = 1; default = 2;}.${opt}` might be clearer?
