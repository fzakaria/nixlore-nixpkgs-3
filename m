From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elasticsearch: 2.3.4 -> 2.4.0
Date: Wed, 28 Sep 2016 03:00:08 +0000
Message-ID: <19026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19026
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Elasticsearch 2.4.0 is the latest stable version of elasticsearch. For release announcement see:
https://www.elastic.co/blog/elasticsearch-2-4-0-released
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)

```
$ nixos-option nix.useSandbox
Value:
true

Default:
false
```
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux

```
$ nixos-version
16.09beta264.aadcffc (Flounder)
```
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)

It did require I set the `ES_HOME` env var, but this appears to be the same behavior as the current master for package `elasticsearc2`.

```
$ /nix/store/mfil35ssky14jiwjhf32sz2zawkbzinx-elasticsearch-2.4.0/bin/elasticsearch --version
Version: 2.4.0, Build: ce9f0c7/2016-08-29T09:14:17Z, JVM: 1.8.0_122
```
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19026
base-commit: dad5651bd4f2376294ad3159c0361e03fb91cb06
