From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Sun, 01 Mar 2020 21:35:00 +0000
Message-ID: <80812.rc386142924@nixpkgs.nixlore.dev>
In-Reply-To: <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r386142924
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/default.nix b/pkgs/tools/networking/connman/default.nix
> @@ -1,59 +1,171 @@
> [...]
> +    ++ stdenv.lib.optionals (enableVpnc) [ vpnc ]
> +    ++ stdenv.lib.optionals (enablePolkit) [ polkit ]
> +    ++ stdenv.lib.optionals (enablePptp) [ pptp ppp ]
> +    ++ stdenv.lib.optionals (firewallType == "iptables") [ iptables ]
> +    ++ stdenv.lib.optionals (firewallType == "nftables") [ libnftnl ]
> +  ;
>  
> +  # Fix file program not found

```suggestion
  # fix invalid path to 'file'
```
