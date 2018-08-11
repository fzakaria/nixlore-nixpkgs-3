From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: fix tzdata path
Date: Sat, 11 Aug 2018 18:23:02 +0000
Message-ID: <44913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44913
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The timezone path is set incorrectly. Since e8682cafd6106ff33a589fc644fa5294a86b14c0 `tzdata` is used by default which broke my PostgreSQL installations.

PostgreSQL does use the full path to the timezone files as zone name. Thus the following does currently not work:

```
SELECT now() AT TIME ZONE 'Europe/Vienna';
```

While this does:

```
SELECT now() AT TIME ZONE 'share/zoneinfo/Europe/Vienna';
```

Timezone names can also be checked with:

```
SELECT * from pg_timezone_names;
```

This patch corrects the path set during configuration.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@ocharles, @dingxiangfei2009

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44913
base-commit: c7596ef7425e5209b74faf5a07e22f9a5d562f5a
