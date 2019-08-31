From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ectool: init at 4.9
Date: Sat, 31 Aug 2019 12:19:19 +0000
Message-ID: <66494.c526826078@nixpkgs.nixlore.dev>
In-Reply-To: <66494@nixpkgs.nixlore.dev>
References: <66494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66494#issuecomment-526826078
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Somehow I did not notice arch64 failure... disappointed  @petabyteboy want to take a look?
>
> I think the error,
>
> ```
> ec.c:22:10: fatal error: sys/io.h: No such file or directory
>  #include <sys/io.h>
> ```
>
> typically means something needs porting. Didn't look at the source though.

From https://bugzilla.redhat.com/show_bug.cgi?id=1116162:
```
The sys/ headers are architecture and OS dependent. They do not exist across all targets and io.h in particular is intended for very lowl-level non-portable uses often in coordination with the kernel. The only targets that provide sys/io.h are x86*, Alpha, IA64, and 32-bit ARM. No other systems provide it.
```
So either way this has do be done in upstream glibc or coreboot.
