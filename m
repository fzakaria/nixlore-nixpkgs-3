From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.openarena: port to python
Date: Sun, 01 Dec 2019 00:38:45 +0000
Message-ID: <74759.rc352312198@nixpkgs.nixlore.dev>
In-Reply-To: <74759.patch.8f6bea4ae9b6@nixpkgs.nixlore.dev>
References: <74759@nixpkgs.nixlore.dev> <74759.patch.8f6bea4ae9b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74759#discussion_r352312198
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openarena.nix b/nixos/tests/openarena.nix
> @@ -23,14 +23,19 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -      $machine->waitUntilSucceeds("journalctl -u openarena.service | grep 'resolve address: dpmaster.deathmask.net'");
> +      machine.wait_until_succeeds(
> +          "journalctl -u openarena.service | grep 'resolve address: dpmaster.deathmask.net'"
> +      )
>  
>        # Check it's possible to join the server.
> -      $machine->succeed("echo -n -e '\\xff\\xff\\xff\\xffgetchallenge' | socat - UDP4-DATAGRAM:127.0.0.1:27960 | grep -q challengeResponse");
> +      # Can't use substring match instead of grep because the output is not utf-8

Ah! I recall trying to use substring matching and it failing, and I didn't look into why. Good to know!
