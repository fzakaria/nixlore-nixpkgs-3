From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.bees: port to python
Date: Sun, 24 Nov 2019 10:32:55 +0000
Message-ID: <74001.rc349915086@nixpkgs.nixlore.dev>
In-Reply-To: <74001.patch.ca12e08caabc@nixpkgs.nixlore.dev>
References: <74001@nixpkgs.nixlore.dev> <74001.patch.ca12e08caabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74001#discussion_r349915086
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bees.nix b/nixos/tests/bees.nix
> @@ -29,27 +29,31 @@ import ./make-test.nix ({ lib, ... }:
> 
>    testScript =
>    let
> -    withRetry = content: maxTests: sleepTime: ''
> -      max_tests=${lib.escapeShellArg maxTests}; sleep_time=${lib.escapeShellArg sleepTime}; for ((i=0; i<max_tests; i++)); do ${content} && exit 0; sleep "$sleep_time"; done; exit 1;
> +    someContentIsShared = loc: pkgs.writeScript "some-content-is-shared" ''

Can we use `writeShellScript`? It puts the correct shebang right away `runtimeShell`.
