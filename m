From: "mm--" <mm--@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] rPackages.RMariaDB, rPackages.RMySQL: Fix builds
Date: Fri, 01 Nov 2019 10:33:13 +0000
Message-ID: <72413.c548742212@nixpkgs.nixlore.dev>
In-Reply-To: <72413@nixpkgs.nixlore.dev>
References: <72413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72413#issuecomment-548742212
X-GitHub-Login: mm--
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: This is just to fix 19.09. On `master`, `mysql.connector-c` is replaced by `libmysqlclient` (which is also the same as `mariadb-connector-c`). In `master`, `libmysqlclient` *does* contain `bin/mysql_config` and `bin/mariadb_config` which `RMySQL` and `RMariaDB` use in their `configure` scripts to set `PKGCONFIG_CFLAGS` and `PKGCONFIG_LIBS`.
