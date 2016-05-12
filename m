From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils-2.2 couldn't be built
Date: Thu, 12 May 2016 15:45:31 +0000
Message-ID: <14606.c218798751@nixpkgs.nixlore.dev>
In-Reply-To: <14606@nixpkgs.nixlore.dev>
References: <14606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14606#issuecomment-218798751
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried applying the patch from the mailing list. It seems to solve the immediate problem but unfortunately I'm hitting additional problems which I don't know how to solve.

https://github.com/dbrock/nixpkgs/commit/fe17d798449f77882d9a5ae30bda8aad37620b20

```
[...]
  GEN    mu_port.doc
  GEN    mu_scm.doc
  GEN    mu_util.doc
  GEN    guile-procedures.texi
make  all-am
make[3]: Entering directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/libmu_scm'
  CC     mu_address.lo
/nix/store/d20f169ryps7ds2qak0r5n1f4hhxr80h-bash-4.3-p42/bin/bash ../libtool --silent --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I.. -I. -I.. -I../include  -I../include -I../mailbox -I../libproto/include -I/nix/store/65x8pj1ys3p03l7npxdicb598zysbspc-guile-1.8.8/include  -pthread  -DSYSCONFDIR=\"/nix/store/wcxx2sgrqa6l8vkp14q4822xv9pgm134-mailutils-2.2/etc\"  -g -O2 -c -o mu_address.lo mu_address.c
mu_address.c: In function 'mu_scm_address_init':
mu_address.c:183:1: error: expected expression before '}' token
 }
 ^
In file included from mu_address.c:182:0:
./mu_address.x:8:2: error: too few arguments to function 'scm_c_define_gsubr'
  scm_c_define_gsubr (s_scm_mu_username_to_email, 
  ^
In file included from /nix/store/65x8pj1ys3p03l7npxdicb598zysbspc-guile-1.8.8/include/libguile.h:52:0,
                 from ../include/mailutils/guile.h:23,
                 from mu_scm.h:53,
                 from mu_address.c:20:
/nix/store/65x8pj1ys3p03l7npxdicb598zysbspc-guile-1.8.8/include/libguile/gsubr.h:47:13: note: declared here
 SCM_API SCM scm_c_define_gsubr (const char *name, 
             ^
mu_address.c:183:1: error: expected ')' before '}' token
 }
 ^
[...]
```
