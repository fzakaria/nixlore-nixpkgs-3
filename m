From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Apply packageOverrides package-by-package
Date: Mon, 19 Oct 2015 20:18:02 +0000
Message-ID: <9400.c149333948@nixpkgs.nixlore.dev>
In-Reply-To: <9400@nixpkgs.nixlore.dev>
References: <9400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9400#issuecomment-149333948
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Updated, this uses an approach similar to haskellPackages.

> This sets of functions / value is very hard to read.

It should be clearer now that `magicMerge` is its own function, please tell me if there is still an issue.

> Why do we have to do that? I would expect that we could manage to avoid recursive dependencies manually without having to rely on the package dependencies?

We don't "have" to, it's just that this provides more convenient behavior. With the override-Packages approach, you have to write out `self` and `super` every time. `magicMerge` prescribes a particular usage pattern, `foo = some-combination-of self.bar self.baz super.foo`, which seems to be used in all the overriding code I could find, and provides syntax sugar, `foo = with pkgs; some-combination-of bar baz foo`

> Being able to define a set of packages extending the previous one (extending) is as useful as being able to replace a set of packages as a replacement (overriding) of the previous one (bootstraping).

`overridePackages` can chain (pkgs.overridePackages.overridePackages), and `magicMerge` can extend (Defining new attributes/packages). I'm not sure what else is needed.

> What is the overhead in terms of time of evaluation to compute the derivation of a NixOS image?
```
$ `which time` -v <command>

        Command being timed: "bash -c ~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs-clean -k --show-trace &> /dev/null"
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:24.82
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:24.92
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:24.96
        Maximum resident set size (kbytes): 1523568
        Maximum resident set size (kbytes): 1523940
        Maximum resident set size (kbytes): 1524140

        Command being timed: "bash -c ~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs -k --show-trace &> /dev/null"
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:27.14
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:27.30
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:27.39
        Maximum resident set size (kbytes): 1665804
        Maximum resident set size (kbytes): 1666080
        Maximum resident set size (kbytes): 1666380

        Command being timed: "bash -c ~/nix/inst/bin/nix-instantiate --readonly-mode --eval -E "import ~/nixpkgs-clean {}" -k --show-trace &> /dev/null"
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:00.10
        Maximum resident set size (kbytes): 16520
        Maximum resident set size (kbytes): 16584
        Maximum resident set size (kbytes): 16600

        Command being timed: "bash -c ~/nix/inst/bin/nix-instantiate --readonly-mode --eval -E "import ~/nixpkgs {}" -k --show-trace &> /dev/null"
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:00.10
        Maximum resident set size (kbytes): 16132
        Maximum resident set size (kbytes): 16196
        Maximum resident set size (kbytes): 16312

        Command being timed: "bash -c ~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs-clean -A firefox -k --show-trace &> /dev/null"
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:00.39
        Maximum resident set size (kbytes): 58520
        Maximum resident set size (kbytes): 58544
        Maximum resident set size (kbytes): 58584

        Command being timed: "bash -c ~/nix/inst/bin/nix-instantiate --readonly-mode ~/nixpkgs -A firefox -k --show-trace &> /dev/null"
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:00.34
        Maximum resident set size (kbytes): 44516
        Maximum resident set size (kbytes): 44588
        Maximum resident set size (kbytes): 44656

        Command being timed: "bash -c ~/nix/inst/bin/nix-instantiate --readonly-mode -k ~/nixpkgs-clean/nixos &> /dev/null"
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:13.68
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:13.68
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:13.76
        Maximum resident set size (kbytes): 1031272
        Maximum resident set size (kbytes): 1031532
        Maximum resident set size (kbytes): 1031768

        Command being timed: "bash -c ~/nix/inst/bin/nix-instantiate --readonly-mode -k ~/nixpkgs/nixos &> /dev/null"
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:12.92
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:12.97
        Elapsed (wall clock) time (h:mm:ss or m:ss): 0:12.98
        Maximum resident set size (kbytes): 905148
        Maximum resident set size (kbytes): 905276
        Maximum resident set size (kbytes): 905980
```
So it seems to be faster/ lower memory in all cases except for fully evaluating the full nixpkgs set.
