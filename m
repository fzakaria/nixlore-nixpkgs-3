From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcaca built with only BMP support?
Date: Sat, 17 Sep 2016 01:22:03 +0000
Message-ID: <18683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18683
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`man cacaview` says:

> cacaview can load the most widespread image formats: PNG, JPEG, GIF,
> PNG, BMP etc.

However, if I try to open a PNG image in `cacaview`, `cacaview` says:

> Error loading <file>. Only BMP is supported.

Looking at `pkgs/development/libraries/libcaca/default.nix`, it
doesn't look like any image format libraries are passed to it, and I'm
guessing that the BMP support is built in.

Why is `libcaca` built with only BMP support, if I'm correct in
guessing that it is?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18683
