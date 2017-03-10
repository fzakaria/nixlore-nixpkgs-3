From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update dd agent
Date: Fri, 10 Mar 2017 02:43:46 +0000
Message-ID: <23682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23682
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`dd-agent` is currently broken on master and 17.03. This happened when this PR was merged, this broke `dd-agent`'s dependency on `docker` python package in NixOS (it depends on 1.10.x, and 2.x changes symbols around): https://github.com/NixOS/nixpkgs/pull/22201/files

I also added missing python package dependencies in `dd-agent` for `python-etcd` and `consul`.

As a separate commit I also updated the `dd-agent` package sources from 5.5.2 -> 5.11.2 and create appropriate git logs as per contributing guide for each.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Output from `nox-review`:
```bash
<redacted>
Result in /run/user/1000/nox-review-0i73b82r
total 0
lrwxrwxrwx 1 spotter users 67 Mar  9 20:42 result -> /nix/store/1374i67agihx6n5c1374awvsr08l77rf-python2.7-docker-1.10.6
lrwxrwxrwx 1 spotter users 59 Mar  9 20:42 result-2 -> /nix/store/m2kbqm0l4xqy3bzvngacvraaj6l6978g-dd-agent-5.11.2
lrwxrwxrwx 1 spotter users 67 Mar  9 20:42 result-3 -> /nix/store/wpmiy1wckhmj12zg0m8idg01z5pkpwkf-python3.5-docker-1.10.6
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23682
base-commit: 985f54f5fc5bfedd3848215f167a17a7d02769f7
