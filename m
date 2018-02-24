From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (nix.package = pkgs.nixUnstable) running basic nix-shell or nix-repl commands causes user to be logged out
Date: Sat, 24 Feb 2018 20:07:22 +0000
Message-ID: <35485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35485
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running [section 6.5 of nixpills](https://nixos.org/nixos/nix-pills/our-first-derivation.html#idm140737316376752) or even `nix-shell -p nix-info --run "nix-info -m"` causes the current user to be logged out.


### Steps to reproduce
```
$ nix-repl --version
nix-repl (Nix) 1.11.16
$ nix-shell -p nix-info --run "nix-info -m"
# ... user session crashes and I have to log back in
```

Let me know what logs you want. I didn't see anything in `journalctl -xe` that jumped out to me

## Technical details


> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
> results.

I cannot do this, as my user is logged out when I do

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35485
