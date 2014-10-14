From: "ibeex" <ibeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpcap fails build on Darwin
Date: Tue, 14 Oct 2014 12:27:08 +0000
Message-ID: <4515.c59034395@nixpkgs.nixlore.dev>
In-Reply-To: <4515@nixpkgs.nixlore.dev>
References: <4515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4515#issuecomment-59034395
X-GitHub-Login: ibeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it compile now works, but then I get 

```
...
gzipping man pages
stripping (with flags -S) in  /nix/store/mx80pxr2d6mh5z2wqbwwv7g58bl2ic3k-libpcap-1.5.3/lib  /nix/store/mx80pxr2d6mh5z2wqbwwv7g58bl2ic3k-libpcap-1.5.3/bin
/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/strip: can't process non-object and non-archive file: /nix/store/mx80pxr2d6mh5z2wqbwwv7g58bl2ic3k-libpcap-1.5.3/bin/pcap-config
patching script interpreter paths
/nix/store/mx80pxr2d6mh5z2wqbwwv7g58bl2ic3k-libpcap-1.5.3/bin/pcap-config: interpreter directive changed from " /bin/sh" to "/nix/store/j7jihsg8r6z09bcdn0p9rhsia7pks3np-bash-4.2-p47/bin/sh  "
error: file ‘CYCLE’ was not found in the Nix search path (add it using $NIX_PATH or -I)
```

now If I again try install I get only that error

```
nix-env -f $NIXPKGS -i libpcap-1.5.3                                                                                                  
installing ‘libpcap-1.5.3’
error: file ‘CYCLE’ was not found in the Nix search path (add it using $NIX_PATH or -I)
```
