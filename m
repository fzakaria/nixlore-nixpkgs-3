From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: universal-ctags can't create tempfile
Date: Thu, 04 Jan 2018 07:03:53 +0000
Message-ID: <33124.c355212619@nixpkgs.nixlore.dev>
In-Reply-To: <33124@nixpkgs.nixlore.dev>
References: <33124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33124#issuecomment-355212619
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I compile in a nix-shell the code with
```
  autoreconfPhase = ''
    ./autogen.sh --tmpdir=/tmp
  '';
```
and call the binary with $HOME/source/ctags ... , it works fine, but when I tried my PR, it failed with the strace
```
29154 open("/nix/store/1mfabh5z210das277bf4vvlx5mawxsjn-universal-ctags-2018-01-04/etc/ctags/preload", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
29154 lstat("ctags", 0x7ffc1d7c8b10)    = -1 ENOENT (No such file or directory)
29154 getpid()                          = 29154
29154 openat(AT_FDCWD, "/tmp/nix-build-universal-ctags-2018-01-04.drv-0/tags.6n56zQ", O_RDWR|O_CREAT|O_EXCL, 0600) = -1 ENOENT (No such file or directory)
29154 write(2, "ctags: ", 7)            = 7
29154 write(2, "cannot open temporary file", 26) = 26
29154 write(2, " : No such file or directory", 28) = 28
29154 write(2, "\n", 1)                 = 1
```

I tried with `--enable-tmpdir=/tmp` to no avail. I believe the build files might pickup the TMPDIR variable set during the nix-build which might override the cmdline flag ?
