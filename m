From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox: libgcc_s.so.1 must be installed for pthread_cancel to work.
Date: Tue, 05 Jun 2018 22:56:37 +0000
Message-ID: <41034.c394886367@nixpkgs.nixlore.dev>
In-Reply-To: <41034@nixpkgs.nixlore.dev>
References: <41034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41034#issuecomment-394886367
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cyraxjoe The chroot env looks like this:
```
$ cat $(nix path-info -f '<nixpkgs>' dropbox)/bin/dropbox
#! /nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash
exec /nix/store/yscbhpi23bqdy12zydxgbfnsffnx1dj0-chrootenv /nix/store/dgdbjzq9nm9w3myq8cvr1bcgzwa0aksx-dropbox-init "$(pwd)" "$@"

$ cat /nix/store/dgdbjzq9nm9w3myq8cvr1bcgzwa0aksx-dropbox-init
#! /nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash
for i in /nix/store/zy532aqjhfwby3vkpr7lwg0nsf1h4yyg-dropbox-fhs/* /host/*; do
  path="/${i##*/}"
  [ -e "$path" ] || /nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin/ln -s "$i" "$path"
done

[ -d "$1" ] && [ -r "$1" ] && cd "$1"
shift

source /etc/profile
exec /nix/store/ix1970whxi1yxg2n0b05xqpav25g1h7r-install-and-start-dropbox "$@"

$ ls /nix/store/zy532aqjhfwby3vkpr7lwg0nsf1h4yyg-dropbox-fhs
bin@  etc/  lib@  lib32@  lib64@  sbin@  usr/

$ find /nix/store/zy532aqjhfwby3vkpr7lwg0nsf1h4yyg-dropbox-fhs/ -name 'libgcc_s*'
/nix/store/zy532aqjhfwby3vkpr7lwg0nsf1h4yyg-dropbox-fhs/usr/lib32/libgcc_s.so
/nix/store/zy532aqjhfwby3vkpr7lwg0nsf1h4yyg-dropbox-fhs/usr/lib32/libgcc_s.so.1
/nix/store/zy532aqjhfwby3vkpr7lwg0nsf1h4yyg-dropbox-fhs/usr/lib64/32/libgcc_s.so
/nix/store/zy532aqjhfwby3vkpr7lwg0nsf1h4yyg-dropbox-fhs/usr/lib64/32/libgcc_s.so.1
/nix/store/zy532aqjhfwby3vkpr7lwg0nsf1h4yyg-dropbox-fhs/usr/lib64/libgcc_s.so
/nix/store/zy532aqjhfwby3vkpr7lwg0nsf1h4yyg-dropbox-fhs/usr/lib64/libgcc_s.so.1
```
