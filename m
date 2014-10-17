From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim and plugin managing
Date: Fri, 17 Oct 2014 15:44:23 +0000
Message-ID: <4569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4569
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we can load system plugins to vim.
But the bug we have is that the `after` folder from plugins isn't loaded.
Yeah, we can improve the current configuration https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/configurable.nix#L11 etc, but everytime we can get bugs anyway.
I think it's a good idea to make [tpope/vim-pathogen](https://github.com/tpope/vim-pathogen) as a mandatory plugin for vim and load everything with it (just as build helper).
The idea is not to make people use pathogen, the idea is to load plugins from the `configuration.nix` and give it to users. Then they can manually install pathogen and use it if they need. We won't provide it to the userspace.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4569
