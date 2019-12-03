From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/tiddlywiki: port to python
Date: Tue, 03 Dec 2019 16:19:26 +0000
Message-ID: <74866.rc353278688@nixpkgs.nixlore.dev>
In-Reply-To: <74866.rc353259144@nixpkgs.nixlore.dev>
References: <74866@nixpkgs.nixlore.dev> <74866.rc353259144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74866#discussion_r353278688
X-GitHub-Login: x123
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

I legitimately have no idea what this particular test does that is not the same thing as the previous "By default creates empty wiki" test. I was literally just porting the behavior over to python from perl. I have simply removed this test since it appears to be a duplicate of a previous test (with a poor description to boot) @tfc
