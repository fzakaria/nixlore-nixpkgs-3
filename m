From: "nikivdev" <nikivdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env:1: maximum nested function level reached error
Date: Mon, 20 Aug 2018 05:25:19 +0000
Message-ID: <45365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45365
X-GitHub-Login: nikivdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install any nix package on macOS I get an error of:

`nix-env:1: maximum nested function level reached`

For example I tried to run `nix-env -iA google-cloud-sdk` and `nix-env -iA tree`. Both give the same error.

### Steps to reproduce

Try to install any package on macOS. 


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
❯ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (1.46 MiB download, 7.85 MiB unpacked):
  /nix/store/26rqlbjq6lr9dr8qdbbrzd6hc1p7f3l6-bash-interactive-4.4-p23
  /nix/store/2sw9js85411yvigfb96cvc72n8bx92rr-nix-info
  /nix/store/6x58x3zswhnsdarl9c56i8p7gjpvqf96-bash-interactive-4.4-p23-doc
  /nix/store/9s12sn4mchl3zga8z4h0jsfjv8nxcplv-bash-interactive-4.4-p23-dev
  /nix/store/pwyp05y9c0m7x7mb5szyjr3qvfwfdz6g-readline-7.0p5
  /nix/store/qd1qy1l14lw2fxl6z1qlnc10p3xc9yz6-bash-interactive-4.4-p23-info
  /nix/store/wzcwqyskfbc5zsd1sc5x001rpwwm50dv-bash-interactive-4.4-p23-man
copying path '/nix/store/6x58x3zswhnsdarl9c56i8p7gjpvqf96-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/qd1qy1l14lw2fxl6z1qlnc10p3xc9yz6-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/wzcwqyskfbc5zsd1sc5x001rpwwm50dv-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/2sw9js85411yvigfb96cvc72n8bx92rr-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/pwyp05y9c0m7x7mb5szyjr3qvfwfdz6g-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/26rqlbjq6lr9dr8qdbbrzd6hc1p7f3l6-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/9s12sn4mchl3zga8z4h0jsfjv8nxcplv-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-18.09pre149107.3878342ef02"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45365
