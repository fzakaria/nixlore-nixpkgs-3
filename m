From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rock64 SD image support
Date: Mon, 19 Feb 2018 03:32:03 +0000
Message-ID: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opening this issue to track my effort to add support for building an SD image for the [Rock64 computer](https://www.pine64.org/?page_id=7147).

Rockchip has a fork of the Linux kernel and u-boot:

* https://github.com/rockchip-linux/kernel
* https://github.com/rockchip-linux/u-boot

But it looks like most people use ayufan's forks:

* https://github.com/ayufan-rock64/linux-kernel
* https://github.com/ayufan-rock64/linux-u-boot

He also has some Docker based build scripts:

* https://github.com/ayufan-rock64/linux-build

For now, I'm attempting to work with ayufan's forks.

I used the scripts in linux-build to generate a `.config` to compare with what Nixpkgs currently generates for me:

* https://gist.github.com/cstrahan/bf9654680c980d3ca24d53bbcffd1831

The build currently fails under nix due to inclusion of non existent headers and such. I'm hoping that that boils down to a difference in Kconfig.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35166
