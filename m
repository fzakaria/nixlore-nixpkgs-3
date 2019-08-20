From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.10.1 -> 0.12.0
Date: Tue, 20 Aug 2019 00:08:53 +0000
Message-ID: <66947.c522800386@nixpkgs.nixlore.dev>
In-Reply-To: <66947@nixpkgs.nixlore.dev>
References: <66947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66947#issuecomment-522800386
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I change `test directory::directory_in_root` to read `/etc2`, create it and run the test with `strace -f` I get:
```
$ rg etc2 strace.txt
6603:[pid  8080] execve("./target/debug/starship", ["./target/debug/starship", "module", "directory", "--path=/etc2"], 0x7f20c0002180 /* 2 vars */ <unfinished ...>
6800:[pid  8080] openat(AT_FDCWD, "/etc2", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
6906:[pid  8080] lstat("/etc2", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
6907:[pid  8080] stat("/etc2/.git", 0x7ffef836f9a0) = -1 ENOENT (No such file or directory)
6908:[pid  8080] stat("/etc2", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
6909:[pid  8080] stat("/etc2/commondir", 0x7ffef836f770) = -1 ENOENT (No such file or directory)
6910:[pid  8080] stat("/etc2/HEAD", 0x7ffef836f770) = -1 ENOENT (No such file or directory)
6922:[pid  8080] write(1, "in \33[1;36m/etc2\33[0m ", 20) = 20
6927:[pid  8079] <... read resumed> "in \33[1;36m/etc2\33[0m ", 32) = 20
```
