From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating plan9port
Date: Sun, 23 Sep 2018 20:36:28 +0000
Message-ID: <47067.c423845998@nixpkgs.nixlore.dev>
In-Reply-To: <47067@nixpkgs.nixlore.dev>
References: <47067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47067#issuecomment-423845998
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr confirmed this was working on NixOS; the issue seems to be that it wouldn't build on Ubuntu for me, nor would the original version before this PR. However, the binaries seem to run without issue.

Original note on my build issues on Ubuntu:

Certain key programs are not being built (`acme` for instance, the whole reason most people want this package most likely :-)). 

I do see some suspicious looking messages during the build:

```

shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libmp/port/mpadd.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libmp/port/mpexp.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libmp/port/mptouv.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libmp/port/mpdigdiv.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libmp/port/mptoui.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libregexp/regerror.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libregexp/regcomp.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libregexp/regsub.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libregexp/regexec.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libregexp/regaux.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libregexp/rregexec.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libregexp/rregsub.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libcomplete/complete.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libgeometry/matrix.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libgeometry/quaternion.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libgeometry/arith3.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libgeometry/transform.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libgeometry/tstack.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libgeometry/qball.o
wrong ELF type
shrinking /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/src/libbin/bin.o
wrong ELF type
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/bin 
patching script interpreter paths in /nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20
/nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/mac/9term.app/Contents/MacOS/9term: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jd
gjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"                                                                                                                                       
/nix/store/sf0gcfpm12b10cmw9zsh4shhi2vd3c3s-plan9port-2018-09-20/plan9/mac/Plumb.app/Contents/MacOS/plumb: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jd

```
