From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: building HEAD w/ changes to libglvnd
Date: Fri, 26 Jul 2019 22:43:26 +0000
Message-ID: <65441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65441
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't be an issue until 19.2, if I had to guess, but since I'm trying to build it, I figued I'd open an issue.

It looks like mesa 19.2 will change how it handles `egl.pc` with regards to `libglvnd`:
* https://gitlab.freedesktop.org/mesa/mesa/commit/1a25980c469b38d2c6456344fe538ad1bcb47f63
* https://github.com/NVIDIA/libglvnd/pull/86

I'm not sure, but I'd guess that libglvnd and mesa will need to update in step, and at least some changes might need to happen with the mesa derivation to handle the lack of `egl.pc`, if that's how it's meant to be built.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65441
