From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim_configurable: add configuration option for XIM support
Date: Tue, 02 Feb 2016 15:24:26 +0000
Message-ID: <12772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12772
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if you install vimHugeX, support for the X Input Method is disabled. Consequently, gvim does not support "compose" or "dead" key sequences, making it more difficult to enter foreign and special characters. A quick search of the IRC channel reveals that a few people have encountered this issue but were unable to resolve it ([e.g.](https://botbot.me/freenode/nixos/2015-11-15/?msg=54184745&page=5)).

With this patch, adding the following to your config.nix will result in vim_configurable being built with XIM support:

```
{
   vim.xim = true;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12772
base-commit: b90f0116cd9581ba713cb58a5d51e5cc537795b3
