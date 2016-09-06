From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRubyGem: fixes gemspec UTF-8 loading issue
Date: Tue, 06 Sep 2016 13:49:10 +0000
Message-ID: <18361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18361
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes https://github.com/manveru/bundix/issues/5

This should probably be back-ported to 16.09 too
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

If a gemspec has UTF-8 characters in it, ruby will fail loading it with

```
invalid multibyte char (US-ASCII)
```

This change forces the encoding to be correct, we assume everyone now
uses UTF-8.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18361
base-commit: 5cbfbb1553e02c27c40387130384019652dcce2b
