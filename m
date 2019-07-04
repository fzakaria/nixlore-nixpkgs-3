From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos] ttrss service does not start
Date: Thu, 04 Jul 2019 19:00:17 +0000
Message-ID: <64312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64312
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description


```
warning: the following units failed: tt-rss.service

● tt-rss.service - Tiny Tiny RSS feeds update daemon
   Loaded: loaded (/nix/store/k2vih7w3gmbv98w5sw0idb8hy933vjyj-unit-tt-rss.service/tt-rss.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2019-07-04 18:56:56 UTC; 1min 29s ago
  Process: 26698 ExecStart=/nix/store/nvgncsvyyr0ifmj6gbhzm2bavwlrcsxh-php-7.2.19/bin/php /var/lib/tt-rss/update.php --daemon (code=exited, status=255)
  Process: 26653 ExecStartPre=/nix/store/0n54s5vmqcsyxpk6dbyvjni16p5yhmd4-unit-script-tt-rss-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 26698 (code=exited, status=255)

Jul 04 18:56:56 moon php[26698]: Fatal error: Uncaught PDOException: SQLSTATE[42P01]: Undefined table: 7 ERROR:  relation "ttrss_version" does not exist
Jul 04 18:56:56 moon php[26698]: LINE 1: SELECT schema_version FROM ttrss_version
Jul 04 18:56:56 moon php[26698]:                                    ^ in /var/lib/tt-rss/include/functions.php:981
Jul 04 18:56:56 moon php[26698]: Stack trace:
Jul 04 18:56:56 moon php[26698]: #0 /var/lib/tt-rss/include/functions.php(981): PDO->query('SELECT schema_v...')
Jul 04 18:56:56 moon php[26698]: #1 /var/lib/tt-rss/update.php(112): get_schema_version()
Jul 04 18:56:56 moon php[26698]: #2 {main}
Jul 04 18:56:56 moon php[26698]:   thrown in /var/lib/tt-rss/include/functions.php on line 981
Jul 04 18:56:56 moon systemd[1]: tt-rss.service: Main process exited, code=exited, status=255/n/a
Jul 04 18:56:56 moon systemd[1]: tt-rss.service: Failed with result 'exit-code'.

```

### Steps to reproduce

Not sure.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.03.git.2516c45 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/var/src/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64312
