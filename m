From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Port NixOS tests to python
Date: Sun, 15 Dec 2019 18:11:56 +0000
Message-ID: <75701.rc357995667@nixpkgs.nixlore.dev>
In-Reply-To: <75701.patch.229a0afb28b9@nixpkgs.nixlore.dev>
References: <75701@nixpkgs.nixlore.dev> <75701.patch.229a0afb28b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75701#discussion_r357995667
X-GitHub-Login: tfc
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

these comments are good candidates for `subtest` titles.
