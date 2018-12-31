From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: generate remote plugin manifest
Date: Mon, 31 Dec 2018 11:45:46 +0000
Message-ID: <53084.c450636710@nixpkgs.nixlore.dev>
In-Reply-To: <53084@nixpkgs.nixlore.dev>
References: <53084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53084#issuecomment-450636710
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the recent fallout on my last refactor (https://github.com/NixOS/nixpkgs/issues/53112, https://github.com/NixOS/nixpkgs/pull/53113) I've added some better error handling and a testcase (we should have more testcases). The error handling is important since we're starting neovim with a vimrc. That vimrc *should* not contain any errors since it was automatically generated, but  in case it does this will make it easier to debug.

I've also added the error handling (e.g. not silently ignoring errors) to the helptag generation, although that is less likely to fail.

I have
- run `nix-review` to make sure all plugins and all testcases build
- verified deoplete works with and without `~/.local/share/nvim/rplugin.vim` present
