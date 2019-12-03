From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/tiddlywiki: port to python
Date: Tue, 03 Dec 2019 15:48:43 +0000
Message-ID: <74866.rc353259144@nixpkgs.nixlore.dev>
In-Reply-To: <74866.patch.c0d5332ab394@nixpkgs.nixlore.dev>
References: <74866@nixpkgs.nixlore.dev> <74866.patch.c0d5332ab394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74866#discussion_r353259144
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tiddlywiki.nix b/nixos/tests/tiddlywiki.nix
> @@ -20,48 +20,53 @@ import ./make-test.nix ({ ... }: {
> [...]
> +          configured.succeed(
> +              "curl --fail -o /dev/null 127.0.0.1:3000 --user somelogin:somesecret"
> +          )
>  
> -    subtest "configured with different wikifolder", sub {
> -      $configured->succeed("test -f /var/lib/tiddlywiki/tiddlywiki.info");
> -    };
> +      with subtest("configured with different wikifolder"):

From reading the subtest title i don't really understand what the high level assumption is. the next subtest title's description however is very good because it tells what your expectation is.
