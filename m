From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: simplify dataDir management, tweaks
Date: Wed, 05 Dec 2018 02:03:13 +0000
Message-ID: <51535.rc238908477@nixpkgs.nixlore.dev>
In-Reply-To: <51535.rc238907008@nixpkgs.nixlore.dev>
References: <51535@nixpkgs.nixlore.dev> <51535.rc238907008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51535#discussion_r238908477
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -70,10 +70,12 @@ in
> [...]
>            Including more tiers is better than including fewer. For example:
> 
> +          <literal>
>                country=us,region=us-west,datacenter=us-west-1b,rack=12
>                country=ca,region=ca-east,datacenter=ca-east-2,rack=4
> 
>                planet=earth,province=manitoba,colo=secondary,power=3
> +          </literal>

Ah, maybe. I'll double check this too. `<example>` doesn't seem to work though (some kind of nested `<para>` conflict, I think?) but I'll look around for this, too.
