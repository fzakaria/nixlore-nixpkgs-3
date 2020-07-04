From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Sat, 04 Jul 2020 13:29:42 +0000
Message-ID: <55635.c653766604@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#issuecomment-653766604
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current vim infra is still a pain for me, like some plugins do need custom configuration, we should make it possible to build vim configuration frameworks. For instance current unicode plugin should have at least:
`let g:Unicode_data_directory='${final.vimPlugins.unicode-vim}/share/vim-plugins/unicode-vim/autoload/unicode'` this line in config.

Also let me post https://envy.shados.net/ that may be too complex for nixpkgs but a source of possible inspiration
