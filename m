From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plasma-chili: init at 0.5.5
Date: Sat, 05 Oct 2019 21:41:37 +0000
Message-ID: <70495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70495
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add an SDDM theme similar to the one in #59016 but this one is specifically made to work with a plasma desktop (according to the maintainer). That along with the other few SDDM PRs (#70492 #70494) makes SDDM configuration much clearer (IMO). Here's a picture of a VirtualBox instance with everything working:

![Screenshot_20191005_173609](https://user-images.githubusercontent.com/4401220/66261162-a3c1ab80-e796-11e9-8bc4-ff0c2131695f.png)
```nix
{
  services.xserver.displayManager.sddm.themePackages = with pkgs; [
    (callPackage ./sddm-theme-plasma-chili.nix {})
  ];
  services.xserver.displayManager.sddm.theme = "plasma-chili";

  services.xserver.displayManager.sddm.faces.michael = "${./face.icon}";
}
```
One question I have is with naming, the package is called `plasma-chili-theme`, but where should l document that a user should set `sddm.theme` to `"plasma-chili"` if they want to correctly use the theme?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70495
base-commit: 9bb92be22b090c039261583dd2b5bee20e787bc3
