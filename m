From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neovim: fix broken build
Date: Tue, 31 May 2016 19:18:11 +0000
Message-ID: <15876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15876
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It seems to me that https://github.com/NixOS/nixpkgs/commit/e9c86755ddf9ccf95e4e270b4ea74dfb9674c953 broke neovim: 

```
patching /nix/store/x8aizkvlv1d8rnns1qf1z6g10xknif9g-neovim-0.1.3/bin/nvim
sed: can't read share/nvim/runtime/autoload/provider/clipboard.vim: No such file or directory
builder for ‘/nix/store/rky8g8kw2hib04vq2v6b977xv39kcyv7-neovim-0.1.3.drv’ failed with exit code 2
error: build of ‘/nix/store/rky8g8kw2hib04vq2v6b977xv39kcyv7-neovim-0.1.3.drv’ failed
```

Seems to me that the fix is to patch `$out/share/...` instead of `share/...` which is what this PR changes. /cc @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15876
base-commit: d3e08497854c1e2bb317f4648943758be1a18369
