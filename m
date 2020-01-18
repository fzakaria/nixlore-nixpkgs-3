From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sslh: make it possible (and the default) to listen on ipv6, plus regression test
Date: Sat, 18 Jan 2020 14:08:16 +0000
Message-ID: <77982.rc368228728@nixpkgs.nixlore.dev>
In-Reply-To: <77982.rc368228044@nixpkgs.nixlore.dev>
References: <77982@nixpkgs.nixlore.dev> <77982.rc368228044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77982#discussion_r368228728
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
> @@ -56,9 +60,9 @@ in
>        };
>  
>        listenAddress = mkOption {
> -        type = types.str;
> -        default = "0.0.0.0";
> -        description = "Listening address or hostname.";
> +        type = types.coercedTo types.str singleton (types.listOf types.str);
> +        default = [ "0.0.0.0" "[::]" ];

Seems surprising to people on IRC, too:
```
14:06 <bennofs> gchristensen: maybe try just 0? i have no idea if that works though
14:06 <hexa-> gchristensen: depends on net.ipv6.bindv6only
14:07 <hexa-> should be 0 though
```
I wonder if `sslh` has a bug preventing this from working.
