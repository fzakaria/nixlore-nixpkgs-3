From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Document that systemd.services.<name>.script is the same as systemd.services.<name>.serviceConfig.ExecStart
Date: Thu, 24 Aug 2017 15:45:55 +0000
Message-ID: <28539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28539
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To reduce potential confusion.

#nixos irc interaction that motivated this:
``` irc
xd1le        ┃ What's the difference between systemd.services.<name>.script and
             ┃ systemd.services.<name>.serviceConfig.ExecStart ? Not sure which
             ┃ to use.
dash         ┃ xd1le: nothing really
xd1le        ┃ dash: hmm ok then thank you
dash         ┃ xd1le: aha, here is the answer:
             ┃ https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L256
dash         ┃ xd1le: 'script' gets written to a file and the filename put in
             ┃ ExecStart.
xd1le        ┃ dash: nice, thank you!
xd1le        ┃ dash: I feel like this should be documented to reduce future
             ┃ confusion
dash         ┃ xd1le: awesome, you should do that :)
```
###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28539
base-commit: 1799e1464722fabbd0473cb9e836caa21e905e66
