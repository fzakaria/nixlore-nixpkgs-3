From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changing mouse settings in GNOME does not work
Date: Tue, 14 Nov 2017 18:34:52 +0000
Message-ID: <31670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31670
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I try to change the primary button, mouse speed or toggle natural scrolling nothing happens. The same settings for touchpad work. It is not caused by the GNOME 3.26 update since it can be reproduced with 3.24 on unstable. Possible culprit: libinput update.

### Steps to reproduce
1. In GNOME, run `gnome-control-center mouse`.
2. Toggle mouse primary button.
3. Try clicking something (e.g. window decoration) with the primary and the secondary button
4. Observe that the secondary button still acts like a primary one and vice versa.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.12, NixOS, 18.03.git.9ea242c (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120249.9ea242c617"`
 - channels(jtojnar): `""`
 - nixpkgs: `/home/jtojnar/Projects/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31670
