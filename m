From: "trusktr" <trusktr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TODO: mention nixos-option and nixos.org/nixos/options.html in manual Chapter 6
Date: Sat, 18 Jan 2020 00:51:36 +0000
Message-ID: <77959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77959
X-GitHub-Login: trusktr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should mention in nixos manual Chapter 6 that options can be dicovered with `nix-option` and http://nixos.org/nixos/options.html. It will help newbs learn how to discover packages more easily.

As a new user, I was sticking everything I wanted inside of the `systemPackages` array, and I didn't not realize that `programs.foo.enable` is a better route to take because it configures many things automatically. For example, `programs.zsh.enable = true` results in `nix-zsh-completions` also being installed as well as features enabled, while writing `environment.systemPackages = [pkgs.zsh]` does not.

This will be helpful to new users.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77959
