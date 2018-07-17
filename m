From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nikola copy read-only files from nix-store and fails then overwriting them
Date: Tue, 17 Jul 2018 18:08:06 +0000
Message-ID: <43685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43685
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The developers don't want to fix it in the software. https://github.com/getnikola/nikola/issues/2962

>Both 1970 dates and invalid permissions are caused by NixOS being crazy, not Nikola.

Would there be any way for us to fix that?

### Steps to reproduce

You can build my website for example:
```
git clone https://github.com/davidak/davidak.de.git
cd davidak.de
nix run '((import <nixpkgs> {}).python3.withPackages (ps: with ps; [Nikola micawber]))'
nikola build
```
Then edit something in the Markdown files in `pages/` or `posts/` and run last command again. See also linked issue for output.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.52, NixOS, 18.03.132803.2f06e04b74e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.03.132803.2f06e04b74e, nixos-hardware, unstable-18.09pre140958.696c6bed4e8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43685
