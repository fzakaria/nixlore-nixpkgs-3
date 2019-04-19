From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: add plugins deoplete-fish, NeoSolarized, vim-choosewin, and vim-fish
Date: Fri, 19 Apr 2019 08:08:51 +0000
Message-ID: <58846.r228621212@nixpkgs.nixlore.dev>
In-Reply-To: <58846@nixpkgs.nixlore.dev>
References: <58846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58846#pullrequestreview-228621212
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for contributing! However please make sure your commits actually do fit [contributing.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

In particular, you should have one commit for each added plugin. Each in the form
```
vimPlugins.deoplete-fish: init at 2018-09-15
```
This can be a bit annoying to achieve with vim plugins since you can only re-generate all plugins at once. But it is possible. The easiest way to do it is like this:

- make sure you're working from the latest nixpkgs master, as merge conflicts are likely
- first make sure all other Plugins are up to date by executing `./update.py` once without having made any modifications. Commit that change with the commit message `vimPlugins: update`.
- add your first plugin to `vim-plugin-names`. Add overrides if necessary. Re-execute `./update.py` which should now only generate the entry for that plugin. Commit your changes as `vimPlugins.plugin-name: init at <ininital version>`.
- repeat for your other plugins
