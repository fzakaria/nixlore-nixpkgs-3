From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Wed, 19 Oct 2016 19:41:12 +0000
Message-ID: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add a simple module that enables Nextcloud + lighttpd + sqlite.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Basic usage:

``` nix
  services.lighttpd = {
    enable = true;
    nextcloud.enable = true;
  };
```

Visit http(s)://server.example/nextcoud to complete the setup. (Remember to
setup HTTPS in your webserver.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19703
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
