From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mktexpk tries to write to HOME
Date: Mon, 01 Apr 2019 17:53:24 +0000
Message-ID: <58697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58697
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
kpathsea: Running mktexpk --mfmode / --bdpi 600 --mag 0+420/600 --dpi 420 ifsym10
mkdir: cannot create directory '././homeless-shelter': Permission denied
mktexpk: /nix/store/syvf8qqn9ns8msf8rr3sxwa338qkg6s4-texlive-combined-2018/share/texmf/web2c/mktexdir /homeless-shelter/.texlive2018/texmf-var/fonts/pk/ljfour/public/ifsym failed.
```

Setting `HOME` to `$TMPDIR` before my build works, but isn't great.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.106, NixOS, 19.09pre172943.da1a2b1eeaf (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(michael): `""`
 - channels(root): `"nixos-19.09pre172943.da1a2b1eeaf, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58697
