From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Something happened to some part of font rendering on 17.09
Date: Sun, 05 Nov 2017 19:56:30 +0000
Message-ID: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After updating from 17.03 to 17.09:

* Java Swing apps no longer have font anti-aliasing turned on by default (can be turned back on by passing `-Dawt.useSystemAAFontSettings=on -Dswing.aatext=true` to the `java` process),

* letter spacing of fonts in XTerm is too large (here: XTerm is on the left, Termite with correct rendering on the right, displaying that same GNU Screen buffer, notice the difference in its width),
  ![](https://i.imgur.com/SHgvNcm.png)

* letter spacing of fonts in Alacritty is crazy (here: Alacritty on the left, Termite on the right)
  ![](https://i.imgur.com/kHbHecW.png)

Everything renders fine back on 17.03.

Alacritty and XTerm configs for the screenshots above:
* https://github.com/michalrus/dotfiles/blob/b2d11c51bc45a95aae0f3258d95704cca5617493/dotfiles/i3/.Xresources.d/30xterm
* https://github.com/michalrus/dotfiles/blob/b2d11c51bc45a95aae0f3258d95704cca5617493/dotfiles/michalrus/base/.config/alacritty/alacritty.yml

/cc @volth 

### Steps to reproduce

1. Install 17.09.
1. Lauch some Java app, XTerm, Alacritty.

## Technical details

* System: 17.09.1989.a86c8599a4 (Hummingbird)
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31294
