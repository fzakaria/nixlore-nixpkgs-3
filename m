From: "kvz" <kvz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Run riak with its `dataDir` as `HOME` so Erlang cookie can be written
Date: Thu, 22 Sep 2016 20:52:39 +0000
Message-ID: <18853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18853
X-GitHub-Login: kvz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this would fix #18852 
###### Motivation for this change

As we're unable to change the Erlang cookie path (`~/.erlang.cookie`), it might be better to make Riak's `dataDir` its `HOME` dir, which is writable. The current solution adds `environment.HOME = "${cfg.dataDir}"` to the service.

Alternatively we could perhaps make it the `riak` user's an actual homedir. I suppose this would also allow scripts to run as this user, but that might not be required or even desired, accumulating state in more/different places.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18853
base-commit: fc4751eccc35326fa58e2b9630d308e8ac36408c
