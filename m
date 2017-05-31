From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update mariadb to 10.2
Date: Wed, 31 May 2017 00:17:18 +0000
Message-ID: <26194.c305045235@nixpkgs.nixlore.dev>
In-Reply-To: <26194@nixpkgs.nixlore.dev>
References: <26194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26194#issuecomment-305045235
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thank you, found the cycle this way. 👍

Seems like I'm now at the libmysqlclient -> libmariadb problem, building php fails because
```
checking for mysql_set_server_option in -lmysqlclient... no
configure: error: wrong mysql library version or lib not found. Check config.log for more information.
```

I'm quite sure this is because `ext/mysqli/config.m4` from php hardcodes the name:
```
MYSQL_LIB_NAME='mysqlclient'
…
PHP_CHECK_LIBRARY($MYSQL_LIB_NAME, mysql_set_character_set, …
```

Arch will probably go with a symlink for compatibility: https://git.archlinux.org/svntogit/packages.git/commit/trunk?h=packages/mariadb&id=fed4e31a80c781e31d8691064e73196ac6731d68
