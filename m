From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Port NixOS tests to python
Date: Sun, 15 Dec 2019 19:11:33 +0000
Message-ID: <75701.rc357998858@nixpkgs.nixlore.dev>
In-Reply-To: <75701.rc357995667@nixpkgs.nixlore.dev>
References: <75701@nixpkgs.nixlore.dev> <75701.rc357995667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75701#discussion_r357998858
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -13,17 +13,21 @@ import ./make-test.nix ({ lib, ... } : {
> [...]
> +    )
>  
> -    $machine->waitForUnit("paperless-server.service");
> +    machine.wait_for_unit("paperless-server.service")
>      # Wait until server accepts connections
> -    $machine->waitUntilSucceeds("curl -s localhost:28981");
> +    machine.wait_until_succeeds("curl -s localhost:28981")
>      # Wait until document is consumed

Done
