From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
Date: Mon, 11 Feb 2019 17:06:15 +0000
Message-ID: <55571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55571
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After updating to latest nixos-unstable, at commit 929cc78363e, I cannot start chromium, I get this error:
```
Fontconfig error: "/etc/fonts/fonts.conf", line 1: Extra content at the end of the document

Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
Fontconfig warning: no <cachedir> elements found. Check configuration.
Fontconfig warning: adding <cachedir>/var/cache/fontconfig</cachedir>
Fontconfig warning: adding <cachedir prefix="xdg">fontconfig</cachedir>
```
And I notice that my `/etc/fonts/fonts.conf` is empty.
Here you can see my fonts config, from my `configuration.nix` file:
https://github.com/jlesquembre/dotfiles/blob/6c158c92910de9d6e3ec1baa3a940e54d5d2660b/nix/configuration.nix#L397-L419
**NOTE**: I notice that if I remove `inconsolata`, the problem disappears, but I don't why, nor if that is the real reason for the issue

### Steps to reproduce

- Rebuild NixOS with:
```
  fonts = {
    enableFontDir = true;
    enableGhostscriptFonts = true;
    fonts = with pkgs; [
      corefonts
      dejavu_fonts
      font-awesome-ttf
      freefont_ttf
      hack-font
      inconsolata
      nerdfonts
      noto-fonts
      noto-fonts-cjk
      noto-fonts-emoji
      powerline-fonts
      roboto
      roboto-mono
      roboto-slab
      ttf_bitstream_vera
      ubuntu_font_family
      unifont
    ];
  };
```
- `cat /etc/fonts/fonts.conf` : file is empty

## Technical details

- system: `"x86_64-linux"`
- host os: `Linux 4.14.98, NixOS, 19.03.git.929cc78 (Koi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.2`
- channels(root): `"nixos-17.09pre104810.d9b36c36c5"`
- nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55571
