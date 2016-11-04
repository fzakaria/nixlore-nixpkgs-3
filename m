From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] volnoti: init at git-2019-09-26
Date: Fri, 04 Nov 2016 22:52:45 +0000
Message-ID: <20175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20175
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add volnoti - https://github.com/davidbrazdil/volnoti

---

I am having some troubles getting this to work. When I start volnoti I get:

```
$ volnoti
ERROR: Couldn't load volume_high.svg. (Couldn't recognize the image file format for file '/nix/store/p5ys8c8g0xflhxxyv8f728y6jgbm0nzf-volnoti-git-2019-09-26/share/pixmaps/volnoti/volume_high.svg')
```
I guess this is [this code](https://github.com/davidbrazdil/volnoti/blob/4af7c8e54ecc499097121909f02ecb42a8a60d24/src/daemon.c#L292) so for some reason `gdk_pixbuf_new_from_file` cannot load the `svg` file. Does anyone have any idea on how to fix this?

Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20175
base-commit: a97db109a20697a14d3ca72a112d05cc0411ae8e
