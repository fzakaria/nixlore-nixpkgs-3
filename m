From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve organization of PHP ecosystem
Date: Sat, 30 Sep 2017 01:34:19 +0000
Message-ID: <24432.c333272902@nixpkgs.nixlore.dev>
In-Reply-To: <24432@nixpkgs.nixlore.dev>
References: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-333272902
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm somewhat familiar with php-src, perhaps I can help. I'm very new to nix, so I apologize if I make a suggestion that is incompatible with the way things are meant to work.

Coming from ubuntu, my expectation would be that `Scan this dir for additional .ini files` in `php -i` would be set to `~/.nix-profile/etc/php/7.0/conf.d` and that extensions installed would write an ini file to this directory. I'm not sure this is possible without making a patch to PHP, since it requires resolving the home directory.

> To avoid needing to recompile everything each time, should this all be done with shared object? I'm not entirely sure between what extensions can/must be statically compiled and what can/must be dynamically linked.

Extensions not compiled statically into PHP are built as dynamic shared objects and opened via `dlopen`. Most extensions can work either way, however there may be some exceptions. Particularly, certain extensions are meant to (also) be consumed by other extensions and expose headers that require that they be compiled statically into php (spl and pdo for example).
