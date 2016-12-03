From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] PostgREST: 0.3.2 -> HEAD
Date: Sat, 03 Dec 2016 15:50:44 +0000
Message-ID: <20884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20884
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update postgrest to latest version and workaround latest Sierra OSX issues (https://github.com/haskell/haddock/issues/508 and https://ghc.haskell.org/trac/ghc/ticket/12479)

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [?] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Updates src to latest, adds dependencies.

I included `enableSharedExecutables` to prevent this error

```
dyld: malformed mach-o: load commands size (33944) > 32768
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20884
base-commit: 698f178d4ed1f04f58936fcfb1a0c0753ee69679
