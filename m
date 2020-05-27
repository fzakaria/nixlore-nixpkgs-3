From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php package does not consider anymore /etc/php.d/xxx.ini
Date: Wed, 27 May 2020 17:12:17 +0000
Message-ID: <89011.c634810644@nixpkgs.nixlore.dev>
In-Reply-To: <89011@nixpkgs.nixlore.dev>
References: <89011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89011#issuecomment-634810644
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shyim correct, this impure side effect inducing behavior was removed. You are encouraged to use `php.buildEnv { extraConfig = '''; ini contents here'''; }` now. In the case that you need to maintain your current workflow I think between command line options, potentially appending/override `PHP_INI_SCAN_DIR`, per directory `.ini` files, and the various `phpOptions` options we can get a working solution for you - and possibly document it in the manual (though we don't want to encourage this as it introduces impure side effects).

Is your use case `php-fpm`, `mod_php`, or simply `php` from the command line?
