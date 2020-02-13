From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable most VM tests
Date: Thu, 13 Feb 2020 18:33:14 +0000
Message-ID: <80036.rc379042953@nixpkgs.nixlore.dev>
In-Reply-To: <80036.patch.2ea4427e3299@nixpkgs.nixlore.dev>
References: <80036@nixpkgs.nixlore.dev> <80036.patch.2ea4427e3299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80036#discussion_r379042953
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -21,298 +21,298 @@ let
> [...]
>    nat.standalone = handleTest ./nat.nix { withFirewall = false; };
> -  ndppd = handleTest ./ndppd.nix {};
> -  neo4j = handleTest ./neo4j.nix {};
> -  nesting = handleTest ./nesting.nix {};
> -  netdata = handleTest ./netdata.nix {};
> +  #ndppd = handleTest ./ndppd.nix {};
> +  #neo4j = handleTest ./neo4j.nix {};
> +  #nesting = handleTest ./nesting.nix {};

this tests nesting.clone and nesting.children, IMHO not a great omission
