From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] influxdb service: fixup postStart script to handle TLS
Date: Sat, 16 Sep 2017 16:10:27 +0000
Message-ID: <29475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29475
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- influxdb service does not start when TLS is enabled. sample configuration.nix below:

```
  services.influxdb = {
    enable = true;
    extraConfig = {
      http = {
        https-enabled = true;
        https-certificate = "/some-path-to-certs/full.pem";
        https-private-key = "/some-path-to-certs/key.pem";
      };
    };
  };
```
- also removed unnecessary quotes for the curl command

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
GitHub: https://github.com/NixOS/nixpkgs/pull/29475
base-commit: 62b9d78b189422d970e3ee4706904664be32ff98
