From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.arcanist-vim: init at 2016-05-27
Date: Wed, 12 Feb 2020 19:19:47 +0000
Message-ID: <79312.c585372611@nixpkgs.nixlore.dev>
In-Reply-To: <79312@nixpkgs.nixlore.dev>
References: <79312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79312#issuecomment-585372611
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a failure of an unrelated plugin:
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bemeurer/.cache/nixpkgs-review/pr-79312-4/build.nix
builder for '/nix/store/yn670mzi6xggidlfa95zimgmlhd190nj-vimplugin-far-vim-2020-02-12.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/ngbhjj2raj3ikvv6py4dq3nq4j4x03iy-source
  source root is source
  patching sources
  configuring
  building
  installing
  Building help tags
  Error detected while processing command line:
  E154: Duplicate tag "g:far#mapping['stoggle_expand_all']" in file /nix/store/iy7s6nplwlw9kdign5xmyyr2b9cvc8zl-vimplugin-far-vim-2020-02-12/share/vim-plugins/far-vim/doc/far.txtFailed to build help tags!
cannot build derivation '/nix/store/4mv1566gnsm9k7v5ai23sf57nx8nlac2-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/4mv1566gnsm9k7v5ai23sf57nx8nlac2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79312
1 package failed to build:
vimPlugins.far-vim

2 package built:
vimPlugins.arcanist-vim vimPlugins.vim-phabricator
```
