From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bloop: add blp linking to bloop
Date: Wed, 25 Mar 2020 14:12:15 +0000
Message-ID: <83361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83361
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When trying to use Bloop with BSP in Intellij IDEA, I was getting an error:

```
Cannot run program "/nix/store/iskjxr3qbdyq72dzh7kmxjvcxy7zd1lf-user-environment/bin/blp" (in directory "/home/karol/workspace/yields/foundation/registry"): error=2, No such file or directory
```

I'm not sure why blp is called, but I [didn't find any issue](https://youtrack.jetbrains.com/issues/SCL?q=blp) in Intellij. So I assume it's something NixOS related.

My naïve solution was to add link from `bloop` to `bsp`, as in this PR, and it worked flawlessly. I'm not sure at all if it's a good solution, but I've been using it for a couple of days now and it just works.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Pinging @tomahna :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83361
base-commit: 60523ef676e18344c203f2131bf65cb556559a38
