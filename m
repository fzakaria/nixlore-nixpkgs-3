From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Sun, 01 Mar 2020 23:11:52 +0000
Message-ID: <80812.rc386150489@nixpkgs.nixlore.dev>
In-Reply-To: <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r386150489
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/default.nix b/pkgs/tools/networking/connman/default.nix
> @@ -52,6 +52,8 @@
>  assert stdenv.lib.asserts.assertOneOf "firewallType" firewallType [ "iptables" "nftables" ];
>  assert stdenv.lib.asserts.assertOneOf "dnsType" dnsType [ "internal" "systemd-resolved" ];
>  
> +let inherit (stdenv.lib) optionals; 
> +

This is currently broken
```suggestion
let 
  inherit (stdenv.lib) optionals;
in
```
