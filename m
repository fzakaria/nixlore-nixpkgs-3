From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Machine-dependent testing in NixOS
Date: Tue, 06 Sep 2016 00:33:29 +0000
Message-ID: <18344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18344
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue to think about the implementation of machine-dependent testing in NixOS.

The idea of machine-dependent test is to have tests automatically generated for a specific machine setup.

Thanks to NixOS declarative configuration, a machine setup is equivalent to its `config`.
So solving machine-dependent testing is solving the `config` <-> tests relationship.

The problem can be divided in two parts, modules and packages.

---
### A. modules

This consist in tying configurations options to tests, examples:
- if `config.services.xserver.displayManager.sddm.enable == true` then enable the `ssdm` test.
- if `config.services.mysql.enable == true && config.services.mysql.replication.role != "none";` then enable the `mysqlReplication` test.

Possible implementations:
#### 1. Module centric

An extra module option that list enabled tests is added.
In the modules implementation, the `config` part, tests are added to the option if needed.

Sample [implementation](https://github.com/openlab-aux/vuizvui/blob/master/modules/core/tests.nix) and [module](https://github.com/openlab-aux/vuizvui/blob/82f21d03274d6a25bb63951d294f69cf7b1052f2/modules/programs/gnupg/default.nix#L104)

Pros:
- Keep test files clean
- Can tie a module to multiple tests

Cons:
- Can be broke by tests attribute path changes
#### 2. Test centric

Tests define a `Config -> Bool` function, that when called with a specific `config` can determine if the test should be run.

Pros:
- Keep module files clean
- Can tie a test to multiple modules

Cons:
- Can be broke by module options changes

---
### B. Packages

Packages can have a simpler approach:
- Packages meta attribute can be used to ties tests and packages
- run any of the tests of `config.environment.systemPackages` packages

Open problems:
- How to run tests for used packages that are not in `config.environment.systemPackages`, like packages called via `${pkgs.foo}` in systemd units
- How to trigger tests depending on specific package configuration options. (`enableFoo` arguments)

---

Discussion moved from #18142
cc @aszlig (feel free to edit the issue description to your liking)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18344
