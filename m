From: "cessationoftime" <cessationoftime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] logstash: wrapProgram to provide jre at runtime
Date: Fri, 30 Sep 2016 02:11:31 +0000
Message-ID: <19096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19096
X-GitHub-Login: cessationoftime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

logstash complains when executing it from CLI if it does not have access to the JRE

``` bash
[root@nixos:~/nixpkgs]# logstash
Could not find any executable java binary. Please install java in your PATH or set JAVA_HOME.
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS - 16.03
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19096
base-commit: 230512f3e4108dd818d3a3f4c8962b765e3de1ad
