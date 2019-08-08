From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Add GNOME3 ISO, Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 04:25:03 +0000
Message-ID: <66313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I think it's a great idea to provide another graphical iso.
I've seen people turn away from nixos because they somehow thought the only DE
choice was plasma5.

This also renames the regular `iso_graphical` image to `iso_graphical_plasma5`.
We already definitely have to organize updating
* https://nixos.org/nixos/download.html

to accommodate this.

Some of you may be interested in the ISO size and it's
* 1.5 GB

---

Probably most important commit here is https://github.com/NixOS/nixpkgs/commit/d3c94894de1bf7a0b219725a337f3423a1f1c661.

The graphical installer will no longer use root, but a less privileged `live` user.
I'm going to quote the commit message here
```
There's many reason why it is and is going to
continue to be difficult to do this:

1. All display-managers (excluding slim) default PAM rules
   disallow root auto login.

2. We can't use wayland

3. We have to use system-wide pulseaudio

4. It could break applications in the session.
   This happened to dolphin in plasma5
   in the past.

```
Because of `1` and `2` it completely prevented me from doing this.
This change was already seen in https://github.com/NixOS/nixpkgs/pull/42610 and my opinion was received as reactive.
I hope this better supports my claim, this is going to be more work for us in the long run to maintain.

Now you could say the ISO should just use slim, but this project is abandoned and we really shouldn't be using it. Not to mention it wouldn't integrate at all with gnome.

###### Things done

I've ran the gnome and plasma5 iso's in qemu and they seemed to work fine.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66313
base-commit: 47b551c6a854a049045455f8ab1b8750e7b00625
