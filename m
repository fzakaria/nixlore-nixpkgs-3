From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss service broken with mysql
Date: Tue, 27 Feb 2018 12:52:17 +0000
Message-ID: <35469.c368863551@nixpkgs.nixlore.dev>
In-Reply-To: <35469@nixpkgs.nixlore.dev>
References: <35469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35469#issuecomment-368863551
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, what I tried to say is that the command fails *because* it has no sudo, but should have, like in the pgsql case at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix#L501.

Try this, this should work (if I got the bash syntax right):
```
echo $(echo 'select count(*) > 0 from information_schema.tables where table_schema = schema()' | sudo -u tt_rss /nix/store/fw1zigv2wiai5yxhzlzsnjra11qfq15z-mariadb-10.2.12/bin/mysql -u tt_rss tt_rss)
```

`preStart` isn't running as tt_rss because of `PermissionsStartOnly = true` at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix#L560 - probably some of the other setup commands like `mkdir -m 755 -p "${cfg.root}"` require root.
