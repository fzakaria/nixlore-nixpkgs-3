From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libidn2 does not build on Darwin
Date: Fri, 10 Feb 2017 18:45:28 +0000
Message-ID: <22595.c279030317@nixpkgs.nixlore.dev>
In-Reply-To: <22595@nixpkgs.nixlore.dev>
References: <22595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22595#issuecomment-279030317
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What the hell, not even the current wget compiles on darwin. :/

```
  CC       ftp.o
ftp.c:1466:19: error: no member named 'rpl_unlink' in 'struct options'
          if (opt.unlink && file_exists_p (con->target))
              ~~~ ^
../lib/unistd.h:1851:19: note: expanded from macro 'unlink'
#   define unlink rpl_unlink
                  ^
1 error generated.
```
