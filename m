From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awesome: add optional gtk3 support (port to 19.03 branch)
Date: Mon, 13 May 2019 20:02:42 +0000
Message-ID: <61465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61465
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Porting https://github.com/NixOS/nixpkgs/pull/61161 to `release-19.03` Cc @rasendubi .
See also https://github.com/NixOS/nixpkgs/pull/61161#issuecomment-491638098

Add optional gtk3 support to Awesome so that the `beautiful.gtk` module can be
used.

The `beautiful.gtk` uses `lgi` to obtain Gtk via gobject-introspect:

    return require('lgi').Gtk

Since the current build does not include the typelib files needed, the above
call fails.

It turns out that both `gtk3` and `atk` (Accessibility toolkit) are needed, so
this commit adds them as optional build inputs.

Setting `gtk3Support` to `true` e.g. in an overlay will make `beautiful.gtk`
work at the cost of an increased closure size (currently 99.6M vs 223.4M).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61465
base-commit: af657b78d4ef2b8c44a4bc95ee44846c38fe3bd5
