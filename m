From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc fails to build non-deterministically
Date: Fri, 14 Aug 2015 09:13:19 +0000
Message-ID: <9212.c131035003@nixpkgs.nixlore.dev>
In-Reply-To: <9212@nixpkgs.nixlore.dev>
References: <9212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9212#issuecomment-131035003
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there's actually a common error message in the full compile logs (in the bug report's attachment):

```
In file included from ../../gcc-4.10-20140720/gcc/gcc-ar.c:22:0:
../../gcc-4.10-20140720/gcc/system.h:512:34: error: declaration of C function ‘const char* strsignal(int)’ conflicts with
In file included from /usr/include/c++/4.7/cstring:44:0,
                 from ../../gcc-4.10-20140720/gcc/system.h:211,
                 from ../../gcc-4.10-20140720/gcc/gcc-ar.c:22:
/usr/include/string.h:562:14: error: previous declaration ‘char* strsignal(int)’ here
```

Wheras the Hydra build fails like this:

```
In file included from ../../gcc-4.9.3/gcc/gcc-ar.c:22:0:
../../gcc-4.9.3/gcc/system.h:506:34: error: conflicting declaration of C function 'const char* strsignal(int)'
 extern const char *strsignal (int);
                                  ^
In file included from /tmp/nix-build-gcc-4.9.3.drv-0/build/prev-x86_64-unknown-linux-gnu/libstdc++-v3/include/cstring:42:0,
                 from ../../gcc-4.9.3/gcc/system.h:205,
                 from ../../gcc-4.9.3/gcc/gcc-ar.c:22:
/nix/store/47ayh028d8c9w0h4dqk1wv1yij1zpgb4-glibc-2.21/include/string.h:563:14: note: previous declaration 'char* strsignal(int)'
 extern char *strsignal (int __sig) __THROW;
              ^
```
