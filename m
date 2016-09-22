From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.28.1 -> 2.28.2
Date: Thu, 22 Sep 2016 18:32:21 +0000
Message-ID: <18826.c248988667@nixpkgs.nixlore.dev>
In-Reply-To: <18826@nixpkgs.nixlore.dev>
References: <18826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18826#issuecomment-248988667
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I can do a new patch(old one broke). But one question before that: Do you want pure paths or impure ones?

Upstream:

```
#define _PATH_LOGIN     "/bin/login"
#endif
#define _PATH_SHUTDOWN  "/sbin/shutdown"
```

https://github.com/karelzak/util-linux/blob/master/include/pathnames.h#L55-L57

+

```
    execv(arg[0], arg);
```

https://github.com/karelzak/util-linux/blob/master/sys-utils/rtcwake.c#L576

Pure:

```
#define _PATH_LOGIN     "/run/current-system/sw/bin/login"
#endif
#define _PATH_SHUTDOWN  "/run/current-system/sw/bin/shutdown"
```

https://github.com/karelzak/util-linux/blob/master/include/pathnames.h#L55-L57

Impure:

```
#define _PATH_LOGIN     "/run/current-system/sw/bin/login"
#endif
#define _PATH_SHUTDOWN  "shutdown"
```

https://github.com/karelzak/util-linux/blob/master/include/pathnames.h#L55-L57

+

```
    execvp(arg[0], arg);
```

https://github.com/karelzak/util-linux/blob/master/sys-utils/rtcwake.c#L576

The difference is that execvp does a search for the binary in the path (https://linux.die.net/man/3/execv https://linux.die.net/man/3/execvp) but it might be a security issue if a user \ package takes-over the login\shutdown namespace...

I'm not sure what motivated the impure patch but if you're already here, I might as well dump the decision on you instead of playing dumb and committing _execv_ -> _execvp_ pointlessly :D
