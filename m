From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] dockerTools: split raw and cooked images
Date: Tue, 17 Dec 2019 06:07:47 +0000
Message-ID: <75810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75810
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses passthru and lazy evaluation to separately create raw and cooked
images. Also caches sha256sum of intermediate layers to greatly speed up
creation of larger layers.

###### Motivation for this change
Building large images with multiple layers requires several repeated iterations of tar/untar and sha256sum of layers resulting in O(n^2) performance. This is a WIP to bring much faster builds to dockerTools.

###### Things done
Ideally this should not change existing semantics, just speed up builds and provide some useful caching behavior and passthru attributes.

eg:
```
nix-build -A dockerTools.examples.layersOrder.raw
```

As a WIP there are some extra echo/printf for debugging and understanding purposes.

- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @grahamc @zimbatm @shlevy @adnelson @antoine

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75810
base-commit: 95c350736d9e420febc6861bd6237a3a2a8e4925
