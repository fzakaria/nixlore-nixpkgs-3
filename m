From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wakatime: 6.0.1 -> 7.0.4
Date: Mon, 06 Mar 2017 01:58:24 +0000
Message-ID: <23546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23546
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to the latest version.

N.B. The `wakatime` CLI works on it's own, but for some reason doesn't seem to play nice with Emacs. So, per these [suggestions](https://github.com/wakatime/wakatime-mode/issues/12), I've configured [`wakatime-mode`](https://github.com/wakatime/wakatime-mode) as follows:

```elisp
(setq wakatime-cli-path "/run/current-system/sw/lib/python2.7/site-packages/wakatime/cli.py"
      wakatime-python-bin "/run/current-system/sw/bin/python2")
```

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23546
base-commit: 35dbe4d0f1c1ff8496d150c14d518b8efda0632f
