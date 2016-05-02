From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox has no icon in KDE 5 since multiple-outputs merge
Date: Mon, 02 May 2016 23:28:05 +0000
Message-ID: <15171.c216394604@nixpkgs.nixlore.dev>
In-Reply-To: <15171@nixpkgs.nixlore.dev>
References: <15171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15171#issuecomment-216394604
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the icon shows up. Did you check for the icons in the output (`$out/opt/dropbox/images/hicolor/16x16/status/*.png`)?
From a quick strace:
dropbox finds the icon:

```
stat("/nix/store/a2pkzwn74ny21bqpfi5hb9br2ylnkfnw-qtbase-5.5.1/lib/qt5/plugins/iconengines/.", 0x7ffcfa29f760) = -1 ENOENT (No such file or directory)
stat("/nix/store/zlj3d5k7wkqrl6vdpl5jmz4siaw7q1sp-dropbox-3.18.1/opt/dropbox/iconengines/.", 0x7ffcfa29f760) = -1 ENOENT (No such file or directory)
stat("/run/current-system/sw/lib/qt5/plugins/iconengines/.", 0x7ffcfa29f760) = -1 ENOENT (No such file or directory)
stat("/nix/var/nix/profiles/default/lib/qt5/plugins/iconengines/.", 0x7ffcfa29f760) = -1 ENOENT (No such file or directory)
stat("/home/groxxda/.nix-profile/lib/qt5/plugins/iconengines/.", 0x7ffcfa29f760) = -1 ENOENT (No such file or directory)
open("/nix/store/zlj3d5k7wkqrl6vdpl5jmz4siaw7q1sp-dropbox-3.18.1/opt/dropbox/images/hicolor/16x16/status/dropboxstatus-logo.png", O_RDONLY|O_CLOEXEC) = 17
fcntl(17, F_SETFD, FD_CLOEXEC)          = 0
fstat(17, {st_mode=S_IFREG|0444, st_size=1778, ...}) = 0
stat("/nix/store/a2pkzwn74ny21bqpfi5hb9br2ylnkfnw-qtbase-5.5.1/lib/qt5/plugins/imageformats/.", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
open("/nix/store/a2pkzwn74ny21bqpfi5hb9br2ylnkfnw-qtbase-5.5.1/lib/qt5/plugins/imageformats", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 18
fstat(18, {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
brk(0x2da4000)                          = 0x2da4000
statfs("/nix/store/a2pkzwn74ny21bqpfi5hb9br2ylnkfnw-qtbase-5.5.1/lib/qt5/plugins/imageformats/", {f_type="EXT2_SUPER_MAGIC", f_bsize=4096, f_blocks=15448575, f_bfree=7321307, f_bavail=6635693, f_files=3932160, f_ffree=3060517, f_fsid={-2107249344, -1946593456}, f_namelen=255, f_frsize=4096, f_flags=4129}) = 0
getdents(18, /* 5 entries */, 32768)    = 144
getdents(18, /* 0 entries */, 32768)    = 0
close(18)                               = 0
```

and also libpng:
`open("/nix/store/jfxwvfpzykyyy72czdjwq34k1nhikj05-libpng-apng-1.6.20/lib/libpng16.so.16", O_RDONLY|O_CLOEXEC) = 7`
