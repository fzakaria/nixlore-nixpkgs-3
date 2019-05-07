From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: statik doesn't evaluate for some reason
Date: Tue, 07 May 2019 21:22:47 +0000
Message-ID: <61106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61106
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
meguca, which relies on it builds fine, but when using say, `nix-shell -p go nodejs emscripten gcc gnumake cmake pkgconfig go-bindata easyjson quicktemplate ffmpeg-full graphicsmagick ghostscript opencv statik`, we get this `error: undefined variable 'statik' at (string):1:251`

I can't figure out why this is happening, as it's properly defined, or at least it seems to be in all-packages.nix


### Steps to reproduce
See above.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.13, NixOS, 19.09pre178795.2ec5e9595be (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre178795.2ec5e9595be, nixpkgs-19.09pre178484.8bc70c937b3"`
 - channels(okina): `"nixos-19.03pre166449.be445a9074f, nixpkgs-19.03pre166583.872502aa56b"`
 - nixpkgs: `/home/okina/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61106
