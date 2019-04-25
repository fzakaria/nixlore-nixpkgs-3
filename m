From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] home-assistant: 0.91.4 -> 0.92.2
Date: Thu, 25 Apr 2019 14:23:31 +0000
Message-ID: <60217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60217
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://www.home-assistant.io/blog/2019/04/24/release-92/

This was a complex update due to home-assistant/home-assistant#22699.
The `parse-requirements.py` script needed quite some changes to account for the new `manifest.json`. But the new code turned out shorter than the old one.
I also have completely rewritten the code that accounts for the `platform = "component"` way of configuration. The respective commit (d280603bd18cb27ce2e6bf6a0f8a163d8568214f) should be backported. This will make it rather useless to use `autoExtraComponents` with a pre-0.92 version of Home Assistant. Is this something that should be possible?

Due to the extensive changes, I invite everyone to test thoroughly. Please bear in mind that you will need to apply d280603bd18cb27ce2e6bf6a0f8a163d8568214f to your nixpkgs checkout if you build your system from one of the release channels.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @netixx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60217
base-commit: 3b481dfdf9e258b0354885c971a7d2edffd39292
