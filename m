From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [wip] docker: 17.03.2-ce -> 17.06.0-ce
Date: Wed, 05 Jul 2017 07:11:06 +0000
Message-ID: <27137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27137
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>

###### Motivation for this change

Release of `docker-ce` happened *and* the repository where the release happens has changed 😅 …

It's still a `WIP`

- because I'm getting an error I can't make sense of (and I don't see how to fix it)
```
/nix/store/bl48w7h24n6379fa200yv60n4pwynd9c-stdenv/setup: line 923: tracePhases: unbound variable
/nix/store/bl48w7h24n6379fa200yv60n4pwynd9c-stdenv/setup: line 125: showBuildStats: unbound variable
builder for ‘/nix/store/s67017nsynrhwipg9amhz1254z1245z0-docker-17.06.0-ce-rc2.drv’ failed with exit code 1
```
- I need to update `containerd` (probably elsewhere)

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27137
base-commit: 45f58142e0c460d5919da156beb5309a74b9f3a7
