From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Avoid patchShebangs in the darwin build
Date: Mon, 01 Jan 2018 14:13:18 +0000
Message-ID: <33084.c354655336@nixpkgs.nixlore.dev>
In-Reply-To: <33084@nixpkgs.nixlore.dev>
References: <33084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33084#issuecomment-354655336
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko your comment made me think, I guess I figured out the reason why it fails due to that 😄

By applying `patchShebangs` we change the modification time of `genprotocol.pl` and this causes that `make` will actually run it.

`genprotocol.pl` depends on `rpcgen` being available. On darwin we don't have it available and this leads to the value `"no"` being set for `RPCGEN` inside of the Makefile.

If my conclusions are correct, then there is nothing to fix in `patchShebangs`. As long as we don't have `rpcgen` available on darwin, we should not apply `patchShebangs` to make it possible to build `libvirt` there.

Details of how I came to this conclusion:

`Makefile.am` contains the following:
```
%protocol.c: %protocol.x %protocol.h $(srcdir)/rpc/genprotocol.pl
        $(AM_V_GEN)$(PERL) -w $(srcdir)/rpc/genprotocol.pl $(RPCGEN) -c \
               $< $(srcdir)/$(subst $(srcdir)/,,$@)

%protocol.h: %protocol.x $(srcdir)/rpc/genprotocol.pl
        $(AM_V_GEN)$(PERL) -w $(srcdir)/rpc/genprotocol.pl $(RPCGEN) -h \
               $< $(srcdir)/$(subst $(srcdir)/,,$@)
```
The Makefile which is generated contains this setting:
```
RPCGEN = no
```
Causing this issue:
```
Can't exec "no": No such file or directory at ./rpc/genprotocol.pl line 45.
cannot run no -h locking/lock_protocol.x: No such file or directory at ./rpc/genprotocol.pl line 45.
```
`config.status` of the failed build contains these fragments:
```
S["HAVE_RPCGEN_FALSE"]="#"
S["HAVE_RPCGEN_TRUE"]=""
S["RPCGEN"]="no"
```
