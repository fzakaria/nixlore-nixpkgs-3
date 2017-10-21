From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: added new patch data-dirs-from-nix-profiles.patch
Date: Sat, 21 Oct 2017 21:09:30 +0000
Message-ID: <30234.c338432589@nixpkgs.nixlore.dev>
In-Reply-To: <30234@nixpkgs.nixlore.dev>
References: <30234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30234#issuecomment-338432589
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deedrah, I think I just used:

```
$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/86c5bfcdc610b06d4c943de9438148cb422e528e.tar.gz -p gnome3.evolution
```

… but with the previous commit SHA1.

But now when I tried that, with the current one:

```
builder for ‘/nix/store/nqirmq896dyngcj4ir1c4x9pllcb3han-liboauth-1.0.3’ failed previously (cached)
```

The error was:

```
/nix/store/xmfz6cv13ippmg425rar74nygmlj06jl-bash-4.4-p12/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CON
FIG_H -I.    -Wall -I/nix/store/agdpcdar9fmjcd4cm3algmjzpxsa5bny-nss-3.32.1/include/nss -I/nix/store/smhc7vh4a57j08j9k
nrc73v6vpnybmj9-nspr-4.16-dev/include  -g -O2 -c -o liboauth_la-oauth.lo `test -f 'oauth.c' || echo './'`oauth.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -Wall -I/nix/store/agdpcdar9fmjcd4cm3algmjzpxsa5bny-nss-3.32.1/include/nss 
-I/nix/store/smhc7vh4a57j08j9knrc73v6vpnybmj9-nspr-4.16-dev/include -g -O2 -c oauth.c  -fPIC -DPIC -o .libs/liboauth_l
a-oauth.o

No such file or directory
 #  include "pk11pub.h"
                       ^
compilation terminated.
make[2]: *** [Makefile:377: liboauth_la-oauth.lo] Error 1

```

So this is unrelated to your PR. Could you give me a command that works for you w/ gedit?

Thank you for your effort! ♥
