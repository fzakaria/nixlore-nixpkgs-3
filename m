From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd 238 breaks my mouse
Date: Sat, 24 Mar 2018 21:03:12 +0000
Message-ID: <37744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37744
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With systemd 238 installed, X no longer recognises my mouse. (A Mad Catz MMO 7.)

I've verified this through bisection; the offending commit is `2d2ab94cd2c74fe4d06391cb1ebd165439ee3d6d`

### Steps to reproduce

Check out the aforementioned commit. Build your system from it. You may need to enable gdm/gnome, and you may need this exact model of mouse.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.03.git.bccde8c4287 (Impala)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/etc/nix-system-pkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37744
