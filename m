From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow cloud-init to support creating btrfs partitions
Date: Tue, 13 Nov 2018 13:50:42 +0000
Message-ID: <50186.c438272329@nixpkgs.nixlore.dev>
In-Reply-To: <50186@nixpkgs.nixlore.dev>
References: <50186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50186#issuecomment-438272329
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting confirms it is, kind of unsurprisingly given it's where the stack trace appeared, 83b27f60ceff23967e477c90bef8e78cc96d50a2.

What is *really* weird is the following:
```
$ nix-build -I . --option restrict-eval true nixos/release.nix -A tests.env --show-trace
... fails with the error message
$ nix-build -I . --option restrict-eval true nixos/tests/env.nix --show-trace
... succeeds
```

Which would appear to imply that the problem comes from the way `release.nix` imports the test, ie. with `import`ing from its `nixpkgs` argument. *But* hydra also builds the `env` test as taken from `release.nix` with `restrict-eval`, and the change appears not to have hindered the latest evals / rebuilds.

So I don't really understand how & why the problem would arise from https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L21-L27 except on hydra. Especially given the fact that the import is the same than the one at https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/make-test.nix#L3, unless the passed `nixpkgs` is some kind of trick (I've tried adding the `config = {};` locally just in case without more success)

Now, let's see if the problem arises with https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L76-L80 too… it doesn't locally. To add to the confusion.

@GrahamcOfBorg build nixosTests.cloud-init

(cc @roberth given our ongoing discussion on https://github.com/NixOS/nixpkgs/issues/50301, in case you have an idea about where this could be going wrong)

TL;DR:
 * This appeared in 83b27f60ceff23967e477c90bef8e78cc96d50a2
 * https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L21-L27 fails to eval on `restrict-eval`… except on hydra
 * https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L76-L80 doesn't fail
