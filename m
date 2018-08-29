From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Wed, 29 Aug 2018 05:47:56 +0000
Message-ID: <45003.rc213551068@nixpkgs.nixlore.dev>
In-Reply-To: <45003.patch.74633687703f@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev> <45003.patch.74633687703f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#discussion_r213551068
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -183,14 +183,15 @@ let
>                  ${flip concatMapStrings ips (ip:
>                    let
>                      cidr = "${ip.address}/${toString ip.prefixLength}";
> +                    brd = if ip ? broadcast then (if ip.broadcast == null then "brd +" else "brd ${ip.broadcast}") else "";

As you set a default value you can be sure that the `broadcast` option exists. You can remove the outer `if` here.
