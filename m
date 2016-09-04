From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kibana: 4.5.2 -> 4.6.0
Date: Sun, 04 Sep 2016 03:21:04 +0000
Message-ID: <18277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18277
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update kibana package from 4.5.2 to 4.6.0.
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Includes supporting binary src for x86_64-linux and x86_64-darwin in addition to x86-linux

nox-review and corresponding `kibana` binary test:

``` bash
nix-shell -p nox --run "nox-review wip"
==> We're in a git repo, trying to fetch it
Building in /run/user/1000/nox-review-n5i1d5go: kibana
/nix/store/svqdl1dg5zrnqxjz3hm8ljpayc904w6v-kibana-4.6.0
Result in /run/user/1000/nox-review-n5i1d5go
total 0
lrwxrwxrwx 1 spotter users 56 Sep  3 20:11 result -> /nix/store/svqdl1dg5zrnqxjz3hm8ljpayc904w6v-kibana-4.6.0

$ cd /run/user/1000/nox-review-n5i1d5go/

$ env BABEL_CACHE_PATH=./.babelcache.json ./result/bin/kibana --version
4.6.0
```

In one terminal:

``` bash
$ env BABEL_CACHE_PATH=./.babelcache.json ./result/bin/kibana -e localhost:9200 -p 5601 --verbose -l . ser
ve
  log   [21:44:10.108] [info][listening] Server running at http://0.0.0.0:5601
^C
```

In another:

``` bash
$ curl -I localhost:5601/
HTTP/1.1 200 OK
kbn-name: kibana
kbn-version: 4.6.0
cache-control: no-cache
Date: Sun, 04 Sep 2016 02:44:33 GMT
Connection: keep-alive

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18277
base-commit: c049fd4a31abc80c69e58cc40393b94eecba061b
