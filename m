From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Sun, 05 Nov 2017 23:39:03 +0000
Message-ID: <31298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This "un-breaks" sage while also updating it to 8.0.

It compiles sage with its dependencies as one big pile, which is not
the best approach but definately better than nothing for now.

To be able to shrink the huge output pile a little, it also splits
docs from the rest of the output.

A fair warning for anybody who would like to test this: The final test build
took 2h 45min on my laptop, with the main package taking up 2.1G and the
docs 1.8GB.

As mentioned in the comments there are some things that could be solved
better, but as it already took more time than expected and I don't know
when or if I will find that time I thought I'd push something working now.

I actually started writing a script to convert the spkg declarations to
nix packages. Thanks to nix we could pin down all those dependencies to the
exact versions used upstream and those versions could co-exist with the newest
versions. It would allow gradual picking of dependencies and overwriting single
dependencies. I'm not sure if I will go through with this though.

Fixes #27335. Also we should close #15732.

###### Motivation for this change

Sage has been broken and outdated for a while.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I tested the execution of bin/sage, but not the other executables as most are irrelevant and/or I don't know what they do.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31298
base-commit: 30f6d630f1908d05da1d22aff80c489f3c09652d
