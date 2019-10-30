From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cracklib "error loading dictionary"
Date: Wed, 30 Oct 2019 09:58:32 +0000
Message-ID: <56179.c547823377@nixpkgs.nixlore.dev>
In-Reply-To: <56179@nixpkgs.nixlore.dev>
References: <56179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56179#issuecomment-547823377
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from https://linux.die.net/man/3/fascistcheck

On a Debian system the database is located in the directory defined by the static constant CRACKLIB_DICTPATH and is set to /var/cache/cracklib/cracklib_dict. None of the subroutines in the cracklib libraries have this location hard-coded into their implementations. It is generated daily with the program /etc/cron.daily/cracklib.

on Ubuntu 14.04.6 LTS:
<pre>
$ find /var/cache/cracklib/ -ls
 34422    4 drwxr-xr-x   2 root     root         4096 Okt 30 10:22 /var/cache/cracklib/
 34525    4 -rw-r--r--   1 root     root         1024 Okt 30 10:22 /var/cache/cracklib/cracklib_dict.hwm
 34517  408 -rw-r--r--   1 root     root       412696 Okt 30 10:22 /var/cache/cracklib/cracklib_dict.pwd
 34518   24 -rw-r--r--   1 root     root        22968 Okt 30 10:22 /var/cache/cracklib/cracklib_dict.pwi
 34553    4 -rw-r--r--   1 root     root           65 Okt 30 10:22 /var/cache/cracklib/src-dicts
</pre>

those files look different from what we have in nixos
