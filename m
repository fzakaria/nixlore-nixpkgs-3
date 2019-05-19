From: "smithtim" <smithtim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MATE Applications menu does not update after installing a package
Date: Sun, 19 May 2019 04:02:04 +0000
Message-ID: <61696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61696
X-GitHub-Login: smithtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing a Nix package, the MATE Applications menu is not updated.  To get the package to appear in the menu, I have to manually refresh it with `killall -s SIGUSR1 .mate-panel-wra`.  The same goes for removing a package.

### Steps to reproduce

I will use Pinta as an example, but the issue occurs with any package that should appear in the Applications menu.

1. Install the package: `nix-env -iA nixos.pinta`
1. Check the menu (in this case under Applications -> Graphics).  Pinta is not there.
1. Run: `killall -s SIGUSR1 .mate-panel-wra`
1. Now Pinta appears in the menu.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.97, NixOS, 18.09.2096.2ff7ef373e5 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61696
