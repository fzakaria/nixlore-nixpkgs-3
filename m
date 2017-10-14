From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Sat, 14 Oct 2017 03:23:41 +0000
Message-ID: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new section to the Nixpkgs manual documenting how to bootstrap and
pin `nixpkgs` without the use of the `NIX_PATH`

The main reasons for including this code in the documentation (as opposed to
a file in the `nixpkgs` repository were):

* To improve discoverability of this trick
* You wouldn't be able to programmatically retrieve the code anyway ☺
* There's no obvious place to include this file in the repository

Credit to @taktoa who authored this code and Awake Security (that sponsored this work and
approved open sourcing it).  I'm only upstreaming the work that was already done

###### Motivation for this change

The `NIX_PATH` is a common source of non-reproducibility in commercial Nix deployments.
This fixes that by not only pinning `nixpkgs` but doing so in such a way that the pinning
process does not itself depend on the `NIX_PATH`

###### Things done

I built this on `macOS`:

```shell
$ nix-build docs/
```

... and opened up the generated documentation to verify that the section
rendered correctly

cc: @peti and @basvandijk, who I mentioned this trick to earlier today

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30399
base-commit: c46fa38c90af96bfd4ffda6091f538022f5ee7bf
