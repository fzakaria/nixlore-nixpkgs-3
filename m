From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Composer needs more ram
Date: Wed, 20 Nov 2019 14:35:24 +0000
Message-ID: <73816.c556029676@nixpkgs.nixlore.dev>
In-Reply-To: <73816@nixpkgs.nixlore.dev>
References: <73816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73816#issuecomment-556029676
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shyim the solution is to adjust the `php.ini` file your version of `php` uses. There are a number of ways to do this. @Ma27 has provided a nice solution for this [here](https://gitlab.com/Ma27/nixexprs/blob/master/pkgs/php/overlay.nix#L24), which you can get some more context for [here](https://github.com/NixOS/nixpkgs/pull/55460#issuecomment-462073602).

Another option which is pretty quick an easy is to place a `php.ini` file under `/etc/php.d`, though this will impact **all** versions of `php` (including `php-fpm` and `mod_php`) which probably is not what you want to do for more than a quick change and revert.
