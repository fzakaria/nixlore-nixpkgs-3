From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: add per-peer routing table option
Date: Mon, 07 Aug 2017 23:48:10 +0000
Message-ID: <27939.rc131791695@nixpkgs.nixlore.dev>
In-Reply-To: <27939.rc131531444@nixpkgs.nixlore.dev>
References: <27939@nixpkgs.nixlore.dev> <27939.rc131531444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27939#discussion_r131791695
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -160,6 +160,14 @@ let
>          interval of 25 seconds; however, most users will not need this.'';
>        };
>  
> +      table = mkOption {
> +        default = "main";
> +        type = types.str;
> +        description = ''The kernel routing table to add this peer's associated

After pondering this problem for a while, I have to agree. Policy routing via `ip rule` can never achieve its full potential if, in a single interface, different routes to the same CIDR range are disallowed anyway. So supporting per-peer routing tables is not that much of a win. Furthermore, having to specify `table` for each peer (if it's not `main`) makes the "correct" setup needlessly complicated.

Linux even gives you BCP{38,84} filtering for free, with `net.ipv4.conf.{default,all}.rp_filter`! Using a single interface for multiple peers now seems only marginally easier in the "server-like" case. It does save private keys and UDP ports, though.

In any case: I've modified the branch accordingly. eaab02b has the goods.
