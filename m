From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/fontconfig: Allow setting default emoji font
Date: Thu, 29 Aug 2019 03:03:25 +0000
Message-ID: <67667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67667
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fontconfig’s `60-generic.conf`, order of preference is established for emoji font family. Because fontconfig parses the config files in lexicographic order, appending each `<prefer>` from `<alias>` element to the family’s prefer list (to be prepended before the family) [1], our font family defaults stored in `52-nixos-default-fonts.conf` will take precedence. That is, of course, unless the default `weak` binding [2] is used. Emoji family binds strongly [3], so we need to set binding to `same` for our `<alias>`es to be considered before the ones from `60-generic.conf`.

By default, we will set the option to all emoji fonts supported by fontconfig, so that emoji works for user if they have at least one emoji font installed. If they have multiple emoji fonts installed, we will use the fontconfig’s order of preference [4].

[1]: https://github.com/bohoomil/fontconfig-ultimate/issues/51#issuecomment-64678322
[2]: https://www.freedesktop.org/software/fontconfig/fontconfig-user.html#AEN25
[3]: https://gitlab.freedesktop.org/fontconfig/fontconfig/commit/cc8442dec85e9d416436d19eeae1783f2d3008f0
[4]: https://gitlab.freedesktop.org/fontconfig/fontconfig/commit/c41c9220181b203d1cf1f6435f6e3735cb7c84ac

#### Blocking PRs
- [x]  #67529 disable fontconfig-penultimate by default
- [x]  #67701 font needed for test

#### Related PRs
- #67663 add joypixels support to fontconfig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67667
base-commit: 6bf3d68b8d11c726c3b2105c6edd4125c0a7a859
