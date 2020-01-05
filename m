From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gdm: refactor to properly handle wayland sessions
Date: Sun, 05 Jan 2020 14:14:00 +0000
Message-ID: <76985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76985
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR tries to address issue #76169.

It is a draft PR since I'm currently stuck on using `systemd.packages` as mentioned by @hedning [here](https://github.com/NixOS/nixpkgs/issues/76169#issuecomment-569458028).

Here is the current state of this PR :

 - **What works** :

   - Listing GNOME session only if user explicitly enables it or if users enable `desktopManager.gnome3`
   - Listing Wayland sessions

    _If you're using a wayland compositor (like Sway) and you want to use GDM, then it works correctly in the current state._

 - **What does not work** :

    Having those 2 options enabled :
    ```
     displayManager.gdm.enable = true;
     desktopManager.gnome3.enable = true;
   ```

I have the feeling it is due to the duplication of `gnome-session` (one with the exposing session file flag, the other one not) in `systemd.packages` :

```
$ nixos-option systemd.packages
Value:
[
  «derivation /nix/store/(hash of not exposed one)-gnome-session-3.34.2.drv»
  «derivation /nix/store/(hash of exposed one)-gnome-session-3.34.2.drv»
]
```

I'm opening this PR to seek help of where I should be heading to from this point. It clearly is a naive implementation, and if you believe this is not the way it should be fixed we can simply dismiss this PR :).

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

###### Notify maintainers

cc @lethalman @jtojnar @hedning @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76985
base-commit: c438ce12a858f24c1a2479213eaab751da45fa50
