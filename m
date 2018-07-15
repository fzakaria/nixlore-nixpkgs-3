From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson cannot build elementary-greeter
Date: Sun, 15 Jul 2018 18:38:23 +0000
Message-ID: <43577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43577
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are trying to package [elementary-greeter](https://github.com/elementary/greeter) but the build fails with “New rpath must not be longer than the old one.” during installation.

They seem to use a `build_rpath` formatted as linker flag, not sure if it is correct thing to do:

https://github.com/elementary/greeter/blob/6c42198b54f6d9eaaaa6c5eb8c7cae16e01dde57/compositor/meson.build#L143

Nevertheless the package builds fine without our [`fix-rpath.patch`](https://github.com/NixOS/nixpkgs/blob/98792fe35152d3470929b40ad83359b605233a76/pkgs/development/tools/build-managers/meson/fix-rpath.patch).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43577
