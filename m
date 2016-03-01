From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crontab not able to read a user crontab from a file
Date: Tue, 01 Mar 2016 21:15:25 +0000
Message-ID: <7730.c190908496@nixpkgs.nixlore.dev>
In-Reply-To: <7730@nixpkgs.nixlore.dev>
References: <7730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7730#issuecomment-190908496
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing strace outputs, a bunch of syscalls are added when accessing the file directly between the close() and stat(). I think it's trying to drop privileges so you can start loading _any_ file on the system. 

```
[pid 13814] close(4)                    = 0
[pid 13814] close(3)                    = 0
[pid 13814] getegid()                   = 100
[pid 13814] geteuid()                   = 0
[pid 13814] getgid()                    = 100
[pid 13814] setresgid(-1, 100, -1)      = 0
[pid 13814] getuid()                    = 1000
[pid 13814] setresuid(-1, 1000, -1)     = 0
[pid 13814] open("woot.txt", O_RDONLY)  = 3
[pid 13814] getgid()                    = 100
[pid 13814] setresgid(-1, 100, -1)      = 0
[pid 13814] getuid()                    = 1000
[pid 13814] setresuid(-1, 1000, -1)     = 0
[pid 13814] stat("/var/cron", {st_mode=S_IFDIR|0710, st_size=4096, ...}) = 0
[pid 13814] chdir("/var/cron")          = -1 EACCES (Permission denied)
[pid 13814] write(2, "cannot chdir(/var/cron), bailing"..., 38cannot chdir(/var/cron), bailing out.
) = 38
```

My uid/gid is 1000 and 100 by the way.
http://man7.org/linux/man-pages/man2/setresuid.2.html
