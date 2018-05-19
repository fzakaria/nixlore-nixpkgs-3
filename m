From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] purple-lurch: init at 0.6.7
Date: Sat, 19 May 2018 21:42:18 +0000
Message-ID: <40795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40795
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change adds the pidgin/libpurple plugin lurch, which provides an implementation for XEP-0384: OMEMO Encryption. As long as the XMPP server of both parties supports OMEMO, this plugin allows for encrypted messaging. See https://github.com/gkdr/lurch

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - ~[ ] macOS~ Technically should build on macOS, but I have no way of confirming.
   - [ ] other Linux distributions
- ~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- ~[ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~
- [X] Tested execution of plugin using `pidgin`
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

![omemo-1](https://user-images.githubusercontent.com/13485450/40273287-84f19366-5b8b-11e8-93b2-c7e4a494a8f0.png)
![ememo-2](https://user-images.githubusercontent.com/13485450/40273286-84dbdc24-5b8b-11e8-83f4-67f32c429955.png)

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40795
base-commit: bc309f5c57ebfff399d0488aa19ef1b6ec1d7088
