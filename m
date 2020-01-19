From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim (and maybe vim): `v:progpath` is set to the unwrapped executable
Date: Sun, 19 Jan 2020 16:25:26 +0000
Message-ID: <78033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78033
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In vim the `v:progpath` read-only variable is set to the `unwrapped` executable which means that plugins that [use it](https://github.com/glacambre/firenvim/blob/master/autoload/firenvim.vim#L222) end up using the wrong executable. This is problematic because the environment isn't set correctly without them.

This causes some problem with firenvim which I have reported at https://github.com/glacambre/firenvim/issues/365.

The solution might not necessarily be to set `v:progpath` to the wrapped executable.

cc @manveru @rvolosatovs @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78033
