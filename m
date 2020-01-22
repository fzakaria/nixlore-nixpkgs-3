From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webkitgtk: 2.26.2 -> 2.26.3
Date: Wed, 22 Jan 2020 15:58:28 +0000
Message-ID: <78303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78303
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

https://webkitgtk.org/2020/01/22/webkitgtk2.26.3-released.html:

>     Fix issues while trying to play a video on NextCloud.
>     Make sure the GL video sink uses a valid WebKit shared GL context.
>     Fix vertical alignment of text containing arabic diacritics.
>     Fix build with icu 65.1.
>     Fix page loading errors with websites using HSTS.
>     Fix web process crash when displaying a KaTeX formula.
>     Fix several crashes and rendering issues.
>

The changelog doesn't mention any security fixes, but I'm guessing it's fine to target master as usual (hydra doesn't have much to do at moment anyways: https://hydra.nixos.org/queue_summary).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78303
base-commit: 376e8a85f5f4d5517ee3949420bb14de195882a7
