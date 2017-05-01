From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luasec: Use old 0.6pre version for lua 5.1
Date: Mon, 01 May 2017 13:25:48 +0000
Message-ID: <25388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25388
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described at https://github.com/voidlinux/void-packages/issues/3778,
luasec 0.6 requires lua 5.2 or newer.  But prosody still requires lua
5.1, so needs an older version of luasec.

Since this will affect any package using luasec on lua 5.1, let's solve
the generic problem.

(This specific version is taken from the upgrade of luasec that breaks
prosody: 70909be2efb6891bc61960fc725a63d19c08982d .  I don't know if
this is the best version to use, but it Works For Me.)

###### Motivation for this change

See commit comment above; prosody didn't work with TLS, and now it does, presumably along with anything else still using lua 5.1.  (Though according to nox-review, prosody appears to be the only affected package...)

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25388
base-commit: 47d352fd28d6c920b859064ffe46896288720320
