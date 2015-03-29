From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't create iso for offline installation
Date: Sun, 29 Mar 2015 00:12:16 +0000
Message-ID: <7059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7059
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Was on ML, copying here._

Using 14.12 branch to generate iso.

My `nixos/modules/installer/cd-dvd/installation-cd-minimal.nix`: https://gist.github.com/jagajaga/b41475f097b0e0b58865

Generating image with `nix-build -A iso_minimal.i686-linux release.nix` (while inside `nixpkgs/nixos` folder).

What I do:
- Running qemu with generated image (with `-net none` option)
- Checking that I can run vlc, teamviewer, dropbox, openbox etc (also Xserver is running)
- Making partition on hard drive
- Mounting to `/mnt`
- Editing `/mnt/etc/nixos/configuration.nix` to https://gist.github.com/jagajaga/b91cb0deb04042dbd40f
- Running `nixos-install`

What I'm getting https://gist.github.com/jagajaga/2a78535bdb9bb6c53b2a

Adding to `installation-cd-minimal.nix`
- `xlibs.xf86videovmware`
- `xlibs.xf86videovesa`
- `xlibs.xf86videointel`
- `xlibs.xf86videoati`
  doesn't affect installation.

Ideas?

Generating iso from `unstable` branch giving me error because of trying to download patch for pulseaudio as a dependence for vlc. (which is already included to image, no?).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7059
