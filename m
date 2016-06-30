From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: NixOS module is broken because of /share/fish/vendor_completions.d
Date: Thu, 30 Jun 2016 03:13:58 +0000
Message-ID: <16614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16614
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The fish NixOS module, enabled by `programs.fish.enable = true;` is broken for me on the nixos-unstable channel. I first commented over on the PR which I believe caused this: https://github.com/NixOS/nixpkgs/pull/14526#discussion_r69010724.
### Steps to reproduce

When I `sudo nixos-rebuild switch` I get this:

```
cannot create directory `/nix/store/m3rrr54qspwiwyzn4gjrys36km6jz1g6-system-path//share/fish/vendor_completions.d': No such file or directory at /nix/store/xz5k60frmvvrj16lf7b0d8h3p0l4l7xw-builder.pl line 186.
builder for ‘/nix/store/bm5q3hs3pnijrjx1yrr647pslmzl986g-system-path.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/z8bwgpzs4wiiv72rm4anc4mx1ixph1w2-nixos-system-conway-16.09pre85931.125ffff.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/z8bwgpzs4wiiv72rm4anc4mx1ixph1w2-nixos-system-conway-16.09pre85931.125ffff.drv’ failed
```

There is a broken-looking path in there with a double slash: `/nix/store/m3rrr54qspwiwyzn4gjrys36km6jz1g6-system-path//share/fish/vendor_completions.d`.

I later realized this error only occurs if you have _no_ packages with `/share/fish/vendor_completions.d`. So, technically, I can work around this error by adding `docker` to `environment.systemPackages`. This also means that to reproduce you must remove any packages with that path.
## Technical details
- System: NixOS 16.09pre85931.125ffff (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre85931.125ffff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16614
