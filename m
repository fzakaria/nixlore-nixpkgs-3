From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice spadmin cannot be run
Date: Sat, 01 Jul 2017 17:38:19 +0000
Message-ID: <26671.c312445548@nixpkgs.nixlore.dev>
In-Reply-To: <26671@nixpkgs.nixlore.dev>
References: <26671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26671#issuecomment-312445548
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix expression for libreoffice wraps the binaries so they appear in /nix/store/\*-libreoffice-\*/bin, making them available on the PATH. The binaries are actually located at /nix/store/\*-libreoffice-\*/lib/libreoffice/program. The problem is the Nix expression wraps spadmin which does not exist in the program directory. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/default.nix#L161

I don't know whether spadmin is supposed to be there or not, but that's what's going on.

What I find interesting is that the symbolic link to the binary doesn't *appear* to be broken:

```
[emmanuel@bin/]$ pwd
/nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/bin
[emmanuel@bin/]$ ls -la
total 68
dr-xr-xr-x 1 root root 362 Dec 31  1969 .
dr-xr-xr-x 1 root root  22 Dec 31  1969 ..
lrwxrwxrwx 3 root root  75 Dec 31  1969 libreoffice -> /nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/bin/soffice
-r-xr-xr-x 2 root root 554 Dec 31  1969 sbase
lrwxrwxrwx 2 root root  93 Dec 31  1969 .sbase-wrapped -> /nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/lib/libreoffice/program/sbase
-r-xr-xr-x 2 root root 554 Dec 31  1969 scalc
lrwxrwxrwx 2 root root  93 Dec 31  1969 .scalc-wrapped -> /nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/lib/libreoffice/program/scalc
-r-xr-xr-x 2 root root 554 Dec 31  1969 sdraw
lrwxrwxrwx 2 root root  93 Dec 31  1969 .sdraw-wrapped -> /nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/lib/libreoffice/program/sdraw
-r-xr-xr-x 2 root root 557 Dec 31  1969 simpress
lrwxrwxrwx 2 root root  96 Dec 31  1969 .simpress-wrapped -> /nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/lib/libreoffice/program/simpress
-r-xr-xr-x 2 root root 554 Dec 31  1969 smath
lrwxrwxrwx 2 root root  93 Dec 31  1969 .smath-wrapped -> /nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/lib/libreoffice/program/smath
-r-xr-xr-x 2 root root 556 Dec 31  1969 soffice
lrwxrwxrwx 2 root root  95 Dec 31  1969 .soffice-wrapped -> /nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/lib/libreoffice/program/soffice
-r-xr-xr-x 2 root root 556 Dec 31  1969 spadmin
lrwxrwxrwx 2 root root  95 Dec 31  1969 .spadmin-wrapped -> /nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/lib/libreoffice/program/spadmin
-r-xr-xr-x 2 root root 556 Dec 31  1969 swriter
lrwxrwxrwx 2 root root  95 Dec 31  1969 .swriter-wrapped -> /nix/store/zn0xp0gj7zwiaasnwimgfa11hmmv36kn-libreoffice-5.2.6.2/lib/libreoffice/program/swriter
[emmanuel@bin/]$ ls ../lib/libreoffice/program/s*
../lib/libreoffice/program/sbase
../lib/libreoffice/program/scalc
../lib/libreoffice/program/sdraw
../lib/libreoffice/program/senddoc
../lib/libreoffice/program/services.rdb
../lib/libreoffice/program/setuprc
../lib/libreoffice/program/simpress
../lib/libreoffice/program/smath
../lib/libreoffice/program/soffice
../lib/libreoffice/program/soffice.bin
../lib/libreoffice/program/sofficerc
../lib/libreoffice/program/swriter

../lib/libreoffice/program/services:
pyuno.rdb                       scriptproviderforjavascript.rdb  services.rdb
scriptproviderforbeanshell.rdb  scriptproviderforpython.rdb

../lib/libreoffice/program/shell:
about.svg
```
