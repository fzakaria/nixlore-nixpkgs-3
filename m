From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging gxi in NixOS
Date: Sun, 24 Mar 2019 22:13:40 +0000
Message-ID: <58227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58227
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there,

there has been an attempt to package gxi in #57878, but that has been closed due to problems with its postinstall script. I basically just want to ask if I can change something upstream to better accommodate for NixOS in [my postinstall script](https://github.com/Cogitri/gxi/blob/master/meson_post_install.sh). It does seem like [Fractal's postinstall script](https://gitlab.gnome.org/GNOME/fractal/blob/master/scripts/meson_post_install.py) works fine for you thought, so I'm kind of puzzled what's going wrong (I don't think any of the postinstall script should even be run in NixOS, or should it? At least other distros handle it in their own ways, hence it is guarded under '-z "$DESTDIR"', but it seems like NixOS doesn't set that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58227
