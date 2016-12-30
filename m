From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] signing-party: 2.2 -> 2.5
Date: Fri, 30 Dec 2016 03:52:58 +0000
Message-ID: <21513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21513
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1) Update the `signing-party` (`pgp-tools`) package (2.2 -> 2.5)
2) Install all (most?) tools (only some of the tools were actually installed at 2.2)

I'd like to get some feedback :smile: E. g. I'm not sure if we should move bigger projects like `caff` into a separate project or just use "[USE flags](https://lastlog.de/blog/posts/useflags_in_nixos.html)"  (Nix expressions) for this (I'd personally prefer the later while the former might be easier for some users (but more difficult to maintain)).

Please note that this isn't ready to be merged yet (or at least shouldn't be merged without further testing).

[2017-01-06: Some runtime dependencies might be missing and I should probably use something like map for the post-install part - I'll have a closer look later...]

Imho this package (upsteam) seems like a big mess (it's an awesome project but it contains many different programs/binaries and most Makefiles only provide a dummy install target for some reason...).

I'll try to improve the upstream sources after finishing this PR.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux (Gentoo+Nix)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Building this requires `libmd` from #21503 (already merged in master).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21513
base-commit: a4ac5506f57f767fd53aebd0eeea8db4c911f83f
