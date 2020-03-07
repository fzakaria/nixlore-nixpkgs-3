From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Sat, 07 Mar 2020 12:59:47 +0000
Message-ID: <81940.c596085863@nixpkgs.nixlore.dev>
In-Reply-To: <81940@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#issuecomment-596085863
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://dev.mysql.com/doc/refman/5.7/en/mysqldump.html#option_mysqldump_quick

`services.mysql.settings.mysqldump.quick = true;` is compatible with this. If you test you should see this works :+1: I will add this to `examples` for clarification.

> l /nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql
> ls: невозможно получить доступ к '/nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql': No such file or directory

This appears to be a bug in `master`, unrelated to this PR. Can you possibly test and confirm?

> You can process the block while maintaining the layout of the lines from the configuration?

I don't think this is possible :disappointed:
