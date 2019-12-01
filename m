From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.moinmoin: port to python
Date: Sun, 01 Dec 2019 09:55:58 +0000
Message-ID: <74753.rc352332743@nixpkgs.nixlore.dev>
In-Reply-To: <74753.patch.0168f41d70a1@nixpkgs.nixlore.dev>
References: <74753@nixpkgs.nixlore.dev> <74753.patch.0168f41d70a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74753#discussion_r352332743
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/moinmoin.nix b/nixos/tests/moinmoin.nix
> @@ -13,12 +13,20 @@ import ./make-test.nix ({ pkgs, lib, ... }: {
> [...]
> +    start_all()
> +
> +    machine.wait_for_unit("moin-ExampleWiki.service")
> +    machine.wait_for_unit("nginx.service")
> +    machine.wait_for_file("/run/moin/ExampleWiki/gunicorn.sock")
> +
> +    page = machine.succeed("curl -L http://localhost/")
> +    assert re.search(r"If you have just installed", page)

if it is just a plain substring that you need to match, then REs are a big oversided. How about:

```suggestion
    assert "If you have just installed" in machine.succeed("curl -L http://localhost/")
```
