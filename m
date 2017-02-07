From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] updating networkmanager and friends
Date: Tue, 07 Feb 2017 18:03:38 +0000
Message-ID: <22528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22528
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

With the recent upgrade of openvpn, my vpn (which is setup via) networkmanager ui stopped working. 

User action is needed as described [here](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=848024#59).

    > openvpn 2.4 breaks backward compatibility by removing the option.
    > There is nothing that nm-openvpn can do about it except requiring
    > users to fix their configuration.
    > 
    > E.g. the Gnome plugin of nm-openvpn for nm-connection-editor has a
    > "Server Certificate Check" combobox. Affected users have to move away
    > from the "Verify subject partially (legacy mode)" setting.

Anyway before realizing this I updated the networkmanager and friends, just in case :)


###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22528
base-commit: bfd7fe8ba5b1b3ae5015f23bcb3ccd64bb708836
