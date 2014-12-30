From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent kerberos changes do not work on Darwin
Date: Tue, 30 Dec 2014 19:43:35 +0000
Message-ID: <5512.c68389947@nixpkgs.nixlore.dev>
In-Reply-To: <5512@nixpkgs.nixlore.dev>
References: <5512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5512#issuecomment-68389947
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build output for `krb5`:

```
building cc_file.so
/nix/store/jk6130sfnnpnpd22bai77acbk93lmlm3-clang-wrapper-3.5.0/bin/clang  -DSHARED -DHAVE_CONFIG_H  -I../../../include -I../../../include -I./ccapi -I. -I.  -DKRB5_DEPRECATED=1 -DKRB5_PRIVATE  -g -O2 -fno-common -Wall -Wcast-align -Wshadow -Wmissing-prototypes -Wno-format-zero-length -Woverflow -Wstrict-overflow -Wmissing-format-attribute -Wmissing-prototypes -Wreturn-type -Wmissing-braces -Wparentheses -Wswitch -Wunused-function -Wunused-label -Wunused-variable -Wunused-value -Wunknown-pragmas -Wsign-compare -Wnewline-eof -Werror=uninitialized -Werror=pointer-arith -Werror=declaration-after-statement -Werror-implicit-function-declaration  -c cc_file.c -o cc_file.so.o && mv -f cc_file.so.o cc_file.so
building kcmrpc.h
mig -header kcmrpc.h -user kcmrpc.c -sheader /dev/null \
    -server /dev/null -I. ./kcmrpc.defs
building cc_memory.so
/nix/store/9dfz6yphqy95ncy36cz2myjs84rny8ji-bash-4.3-p30/bin/bash: mig: command not found
```

Build output for `heimdal`:

```
building heim_ipc.h
mig -header heim_ipc.h -user heim_ipcUser.c -sheader heim_ipcServer.h -server heim_ipcServer.c -I. ./heim_ipc.defs
/nix/store/9dfz6yphqy95ncy36cz2myjs84rny8ji-bash-4.3-p30/bin/bash: mig: command not found
```
