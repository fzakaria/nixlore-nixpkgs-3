From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install GCC on OSX
Date: Sat, 13 Feb 2016 17:19:50 +0000
Message-ID: <12836.c183706074@nixpkgs.nixlore.dev>
In-Reply-To: <12836@nixpkgs.nixlore.dev>
References: <12836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12836#issuecomment-183706074
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the same problem. The only actual error in the log I could find is:

```
make[5]: Entering directory '/private/var/folders/32/gwsrf2s172s9p42gsqs1zqfm0000gn/T/nix-build-gcc-4.9.3.drv-0/build/x86_64-apple-darwin13.4.0/libstdc++-v3/src'
/private/var/folders/32/gwsrf2s172s9p42gsqs1zqfm0000gn/T/nix-build-gcc-4.9.3.drv-0/ccB5oPA9.s:103:17: error: non-local symbol required in directive
        .no_dead_strip L_OBJC_Module
                       ^
Makefile:215: recipe for target 'NXConstStr.lo' failed
```

[gcc-build-log.txt](https://github.com/NixOS/nixpkgs/files/129295/gcc-build-log.txt)

Maybe this could help us out: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=66523
