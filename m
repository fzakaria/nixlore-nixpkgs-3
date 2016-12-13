From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] kubernetes: 1.4.6 -> 1.5.1
Date: Tue, 13 Dec 2016 14:27:50 +0000
Message-ID: <21125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21125
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updating k8s to <s>1.5.0</s> 1.5.1, which supports the Container Runtime Interface.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The tests fail at the moment, because the kube-apiserver has some ACL problem:
```
kubernetes# [   88.484428] kube-apiserver[785]: [192.482µs] [167.339µs] Conversion doneError from server (Forbidden): error when creating "/nix/store/yi7231sbjw2b15ywp9anfac7i2innlm6-redis-master-pod.json": pods "redis" is forbidden: service account default/default was not found, retry after the service account is created
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21125
base-commit: d6517b6e5e111e85ce46c97b366d5f2493533188
