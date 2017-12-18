From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate GNOME wayland support
Date: Mon, 18 Dec 2017 13:05:38 +0000
Message-ID: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Wayland session can be run manually, see https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-335394294

We might need to package few more things like flatpak (for portals, see #33371) and ~~[pipewire](https://github.com/NixOS/nixpkgs/issues/32805)~~ (for screen capture/remote access, done in #34507).

Then we will need to create a session file for the wayland session. For xsessions the code is here

https://github.com/NixOS/nixpkgs/blob/5450c225aeb0bc6e360463e628c65647355d9a66/nixos/modules/services/x11/display-managers/default.nix#L183-L202

but it would be great if we could re-use the already existing ` $(nix-build -A gnome3.gnome_session)/share/wayland-sessions/gnome.desktop`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32806
