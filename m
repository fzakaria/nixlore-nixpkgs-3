From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Drop Xfce 4.12 and promote Xfce module and packageset to 4.14
Date: Mon, 04 Nov 2019 22:00:53 +0000
Message-ID: <72800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72800
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In 19.09 we added a module to interact with Xfce 4.14.
Phase two of my plan for Xfce was to remove the 4.14 subtree and merge it into 4.12.
This means having only one Xfce module that tries to be the latest upstream version and one packageset. This is going to make maintenance a lot simpler and will make contributions more straightforward. In the past, I've noticed people misunderstand where they can contribute their changes for Xfce, what packages to update, why is there multiple sets? Xfce is an important part of nixpkgs and it will need new maintainers as time goes by. I hope to whoever picks this up formally or returns have a straightforward task at hand.

###### Details of change

I've ported over all the expressions at `xfce4-14` to `xfce` using `mkXfceDerivation`.
Existing expressions where there was no counterpart at `xfce4-14` have not been rewritten.

In order for me to promote xfce 4.14 I felt the need to support the `thunarPlugins` interface, so I've synced that patch with upstream and uncommented the code.

###### Things to check for
To users this change should appear like a normal update and it shouldn't require any immediate changes.
.
Specifically users who have configurations using
```
services.xserver.desktopManager.xfce4-14.enable.*
```
should get messages from `mkRenamedOptionModule` because we've renamed everything.

All attributes should be properly aliased, and removed attributes should have `throws` was informative messages without typographic errors.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### ~Opened as a draft because there will probably be eval errors~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72800
base-commit: 687debc45b22212dd18af3d683254a08c30533d0
