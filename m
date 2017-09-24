From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] influxdb sevice: make postStart test work with non-localhost configurations
Date: Sun, 24 Sep 2017 11:38:04 +0000
Message-ID: <29734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29734
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The influxdb postStart script fails when its http port is bound to non-127.0.0.1 addresses ie.

```
  services.influxdb = {
    enable = true;
    extraConfig = {
      http = {
	bind-address = "192.168.1.10:8086";
      };
    };
  };
```
We currently [default](https://github.com/NixOS/nixpkgs/blob/9fc87cc376427ab5a13ebb779452175c426f9f53/nixos/modules/services/databases/influxdb.nix#L42) to `:8086` and this change only uses 127.0.0.1 when the ip is missing from the user's configuraton.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29734
base-commit: f069ee7af68ecb6aea4ac9c3cdbd234e714b726e
