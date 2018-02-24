From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss service broken with mysql
Date: Sat, 24 Feb 2018 21:32:02 +0000
Message-ID: <35469.c368261883@nixpkgs.nixlore.dev>
In-Reply-To: <35469@nixpkgs.nixlore.dev>
References: <35469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35469#issuecomment-368261883
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     sudo -u tt_rss echo $(echo 'select count(*) > 0 from information_schema.tables where table_schema = schema()' | /nix/store/fw1zigv2wiai5yxhzlzsnjra11qfq15z-mariadb-10.2.12/bin/mysql -u tt_rss tt_rss)

You are calling echo as root which is quite pointless – if you want to run the mariadb program as a different user, you need to move into the [command substitution](http://www.tldp.org/LDP/Bash-Beginners-Guide/html/sect_03_04.html#sect_03_04_04). MySQL should not really need sudo, as it has its own user management.

The [`callSql`](https://github.com/NixOS/nixpkgs/blob/247a7504adb193c34fab2c3af8e25ed2b65e3763/nixos/modules/services/web-apps/tt-rss.nix#L507-L512) and the rest of the module looks fine to me, though.
