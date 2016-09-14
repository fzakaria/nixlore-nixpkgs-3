From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] MongoDB service: switch configuration format to YAML
Date: Wed, 14 Sep 2016 04:07:40 +0000
Message-ID: <18574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18574
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Configuration format has changed from MongoDB 2.6 to YAML and MongoDB 2.4 is EOL since March 2016.
The YAML format is the [default format](https://docs.mongodb.com/manual/reference/configuration-options/#configuration-file) and 2.4 configuration file format is meant only for backwards compatibility.

It make sense to have YAML file as default as it is how users would expect to configure MongoDB if they read the upstream documentation.

This will likely break the mongodb service if the used package is `mongodb248`, but as 2.4 is EOL and YAML format is the default and provides more configuration options there is a trade-off to chose.

cc @elitak as he resurrected 2.4.8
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18574
base-commit: 48999a953b3cad3752c5f845484d1e573335a45e
