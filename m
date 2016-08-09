From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem when trying to package nuitka
Date: Tue, 09 Aug 2016 21:50:42 +0000
Message-ID: <17529.c238703233@nixpkgs.nixlore.dev>
In-Reply-To: <17529@nixpkgs.nixlore.dev>
References: <17529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17529#issuecomment-238703233
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to patch sources for nuitka to work correctly. 

running `nuitka script.py` in fact runs python, which runs nuitka MainControl, which spawns new python and feeds it "nuitka" as argument. Trying strace on it, I see:

```
execve("/nix/store/nxy8hlcz7xc79mq9lfp89vbznimdnsxa-python-2.7.12/bin/python2.7", ["/nix/store/nxy8hlcz7xc79mq9lfp89"..., "-S", "nuitka", "file.py"], [/* 106 vars */]) = 0
readlink("nuitka", 0xbfc12c8e, 4096)    = -1 ENOENT (No such file or directory)
lstat64("/home/danbst/dev/nuitka", 0xbfc11be0) = -1 ENOENT (No such file or directory)
stat64("nuitka", 0xbfc14bb8)            = -1 ENOENT (No such file or directory)
stat64("nuitka", 0xbfc15b70)            = -1 ENOENT (No such file or directory)
open("nuitka", O_RDONLY|O_LARGEFILE)    = -1 ENOENT (No such file or directory)
```

At least, it tries to read in CWD. I have to symlink the actual python script to curdir:

```
[nix-shell:~/dev]$ ln -fs /nix/store/cyh9gh2b2qv7aa5kz5zpgr9my3x1rmmi-Nuitka-0.5.20/bin/.nuitka-wrapped nuitka
```

After that nuitka works and successfully compiles.
