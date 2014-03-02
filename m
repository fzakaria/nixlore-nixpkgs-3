From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Sun, 02 Mar 2014 20:53:04 +0000
Message-ID: <1868.c36466330@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-36466330
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it should be able to be installed as a separate package. 
But right now, there are many other libnss_xxx.so shared libraries in current glibc nix store. (see ls result below) From my strace result, I am wondering glibc implicitly assumes the location of libnss_xxx relative to where glibc is located, and then it's troublesome for nix installation.  

```
$ ls $NIX_STORE_DIR/lzl3jyfbdj36x2p0lalf1gx8jspipzn1-glibc-2.18/lib
audit                    libdl.so                libnss_nisplus.so
crt1.o                   libdl.so.2              libnss_nisplus.so.2
crti.o                   libg.a                  libnss_nis.so
crtn.o                   libieee.a               libnss_nis.so.2
gconv                    libm-2.18.so            libpcprofile.so
gcrt1.o                  libm.a                  libpthread-2.18.so
ld-2.18.so               libmcheck.a             libpthread.a
ld-linux-x86-64.so.2     libmemusage.so          libpthread_nonshared.a
libanl-2.18.so           libm.so                 libpthread.so
libanl.a                 libm.so.6               libpthread.so.0
libanl.so                libnsl-2.18.so          libresolv-2.18.so
libanl.so.1              libnsl.a                libresolv.a
libBrokenLocale-2.18.so  libnsl.so               libresolv.so
libBrokenLocale.a        libnsl.so.1             libresolv.so.2
libBrokenLocale.so       libnss_compat-2.18.so   librpcsvc.a
libBrokenLocale.so.1     libnss_compat.so        librt-2.18.so
libbsd-compat.a          libnss_compat.so.2      librt.a
libc-2.18.so             libnss_db-2.18.so       librt.so
libc.a                   libnss_db.so            librt.so.1
libcidn-2.18.so          libnss_db.so.2          libSegFault.so
libcidn.so               libnss_dns-2.18.so      libthread_db-1.0.so
libcidn.so.1             libnss_dns.so           libthread_db.so
libc_nonshared.a         libnss_dns.so.2         libthread_db.so.1
libcrypt-2.18.so         libnss_files-2.18.so    libutil-2.18.so
libcrypt.a               libnss_files.so         libutil.a
libcrypt.so              libnss_files.so.2       libutil.so
libcrypt.so.1            libnss_hesiod-2.18.so   libutil.so.1
libc.so                  libnss_hesiod.so        Mcrt1.o
libc.so.6                libnss_hesiod.so.2      Scrt1.o
libdl-2.18.so            libnss_nis-2.18.so
libdl.a                  libnss_nisplus-2.18.so
```
