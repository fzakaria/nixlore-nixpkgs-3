From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] ttrss service does not start
Date: Mon, 15 Jul 2019 16:53:21 +0000
Message-ID: <64312.c511482011@nixpkgs.nixlore.dev>
In-Reply-To: <64312@nixpkgs.nixlore.dev>
References: <64312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64312#issuecomment-511482011
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so now the https://ttrss.beyermatthi.as/ page is entirely empty. My `journalctl -u tt-rss -fe` tells me:

```
Jul 09 19:04:28 moon 0n54s5vmqcsyxpk6dbyvjni16p5yhmd4-unit-script-tt-rss-pre-start[28105]: Password for user tt_rss:
Jul 09 19:04:28 moon 0n54s5vmqcsyxpk6dbyvjni16p5yhmd4-unit-script-tt-rss-pre-start[28105]: psql: fe_sendauth: no password supplied
Jul 09 19:04:28 moon sudo[28209]: pam_unix(sudo:session): session closed for user tt_rss
Jul 09 19:04:28 moon 0n54s5vmqcsyxpk6dbyvjni16p5yhmd4-unit-script-tt-rss-pre-start[28105]: The database contains some data. Leaving it as it is.
Jul 09 19:04:28 moon systemd[1]: Started Tiny Tiny RSS feeds update daemon.
Jul 09 19:04:28 moon php[28216]: Fatal error: Uncaught PDOException: SQLSTATE[42P01]: Undefined table: 7 ERROR:  relation "ttrss_version" does not exist
Jul 09 19:04:28 moon php[28216]: LINE 1: SELECT schema_version FROM ttrss_version
Jul 09 19:04:28 moon php[28216]:                                    ^ in /var/lib/tt-rss/include/functions.php:981
Jul 09 19:04:28 moon php[28216]: Stack trace:
Jul 09 19:04:28 moon php[28216]: #0 /var/lib/tt-rss/include/functions.php(981): PDO->query('SELECT schema_v...')
Jul 09 19:04:28 moon php[28216]: #1 /var/lib/tt-rss/update.php(112): get_schema_version()
Jul 09 19:04:28 moon php[28216]: #2 {main}
Jul 09 19:04:28 moon php[28216]:   thrown in /var/lib/tt-rss/include/functions.php on line 981
```
