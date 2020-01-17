From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging dracut
Date: Fri, 17 Jan 2020 04:07:03 +0000
Message-ID: <77858.c575455461@nixpkgs.nixlore.dev>
In-Reply-To: <77858@nixpkgs.nixlore.dev>
References: <77858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77858#issuecomment-575455461
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this default.nix:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;
stdenv.mkDerivation rec {
  name = "dracut";
  src = ./.;
  nativeBuildInputs = [
    pkg-config
    kmod
    asciidoc
    libxslt
  ];
  preConfigure = ''
    patchShebangs ./configure
  '';
}
```
I'm getting now:
```
[nix-shell:~/Projects/dracut]$ nix-build
these derivations will be built:
  /nix/store/ng7r9z0aamqvi2b9qm55g1mvdj1v3xf7-dracut.drv
building '/nix/store/ng7r9z0aamqvi2b9qm55g1mvdj1v3xf7-dracut.drv'...
unpacking sources
unpacking source archive /nix/store/j5y47p9nwnpr9lwqbl2w8hwqbzhyj4s6-dracut
source root is dracut
patching sources
configuring
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "/bin/bash" to "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash"
configure flags: --prefix=/nix/store/gkp5sq4qlwwf48q3c5n186nn73af51zb-dracut
building
build flags: SHELL=/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash
gcc -O2 -g -Wall -std=gnu99 -D_FILE_OFFSET_BITS=64 -Wformat -Werror=format-security -Wp,-D_FORTIFY_SOURCE=2 -I/nix/store/7wg0l9szgl79jn1dqghr2rzxwsns97pq-kmod-26/include   -c -o install/dracut-install.o install/dracut-install.c
gcc -O2 -g -Wall -std=gnu99 -D_FILE_OFFSET_BITS=64 -Wformat -Werror=format-security -Wp,-D_FORTIFY_SOURCE=2 -I/nix/store/7wg0l9szgl79jn1dqghr2rzxwsns97pq-kmod-26/include   -c -o install/hashmap.o install/hashmap.c
gcc -O2 -g -Wall -std=gnu99 -D_FILE_OFFSET_BITS=64 -Wformat -Werror=format-security -Wp,-D_FORTIFY_SOURCE=2 -I/nix/store/7wg0l9szgl79jn1dqghr2rzxwsns97pq-kmod-26/include   -c -o install/log.o install/log.c
gcc -O2 -g -Wall -std=gnu99 -D_FILE_OFFSET_BITS=64 -Wformat -Werror=format-security -Wp,-D_FORTIFY_SOURCE=2 -I/nix/store/7wg0l9szgl79jn1dqghr2rzxwsns97pq-kmod-26/include   -c -o install/strv.o install/strv.c
gcc -O2 -g -Wall -std=gnu99 -D_FILE_OFFSET_BITS=64 -Wformat -Werror=format-security -Wp,-D_FORTIFY_SOURCE=2 -I/nix/store/7wg0l9szgl79jn1dqghr2rzxwsns97pq-kmod-26/include   -c -o install/util.o install/util.c
gcc  -o install/dracut-install install/dracut-install.o install/hashmap.o install/log.o install/strv.o install/util.o  -L/nix/store/7wg0l9szgl79jn1dqghr2rzxwsns97pq-kmod-26/lib -lkmod
ln -fs install/dracut-install dracut-install
gcc -O2 -g -Wall -std=gnu99 -D_FILE_OFFSET_BITS=64 -Wformat -Werror=format-security -Wp,-D_FORTIFY_SOURCE=2 -I/nix/store/7wg0l9szgl79jn1dqghr2rzxwsns97pq-kmod-26/include   -c -o skipcpio/skipcpio.o skipcpio/skipcpio.c
gcc   skipcpio/skipcpio.o   -o skipcpio/skipcpio
asciidoc -d manpage -b docbook -o "lsinitrd.1.xml" lsinitrd.1.asc
xsltproc -o "lsinitrd.1" -nonet http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl lsinitrd.1.xml
I/O error : Attempt to load network entity http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl
warning: failed to load external entity "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl"
cannot parse http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl
make: *** [Makefile:91: lsinitrd.1] Error 4
rm lsinitrd.1.xml
builder for '/nix/store/ng7r9z0aamqvi2b9qm55g1mvdj1v3xf7-dracut.drv' failed with exit code 2
error: build of '/nix/store/ng7r9z0aamqvi2b9qm55g1mvdj1v3xf7-dracut.drv' failed
```
Obviously can't load that foreign resource during build. But how to disable?
