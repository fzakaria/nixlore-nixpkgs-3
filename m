From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Mon, 02 Mar 2020 09:12:43 +0000
Message-ID: <80812.rc386270419@nixpkgs.nixlore.dev>
In-Reply-To: <80812.rc386150489@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.rc386150489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r386270419
X-GitHub-Login: doronbehar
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

Right, I haven't tested that. I got it fixed in last push.
