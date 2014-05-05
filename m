From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Referencing a package from config.nix seems to imply a different stdenv
Date: Mon, 05 May 2014 20:50:31 +0000
Message-ID: <2530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2530
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, I've created the following `config.nix` file:
``` nix
{ packageOverrides = pkgs: with pkgs; rec {

systemToolsEnv = pkgs.buildEnv {
    name = "systemTools";
    paths = [
      coreutils findutils gnused gnutar httrack iperf mosh mtr multitail
      p7zip parallel pdnsd gnupg pinentry pv rsync silver-searcher socat
      stow watch xz
    ];
  };

}; }
```
If I install that list of dependencies manually, using:
```
nix-env -i <paths>
```
Then everything installs fine.  But if I install the buildEnv above with:
```
nix-env -iA nixpkgs.systemToolsEnv
```
Then it tries to pull in `binutils`, `gcc-apple-wrapper`, and different derivations for `bash`, `coreutils`, and several other packages.  It _seems_ like it's trying to build these paths using a different stdenv than what gets used by `all-packages.nix`.

How can I determine the "decision chain" which is leading to it trying to use `binutils` when installed one way, but not the other?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2530
