From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go SSL segfault on nix darwin
Date: Thu, 13 Jul 2017 21:59:15 +0000
Message-ID: <27353.c315214005@nixpkgs.nixlore.dev>
In-Reply-To: <27353@nixpkgs.nixlore.dev>
References: <27353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27353#issuecomment-315214005
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason it doesn't segfault when NIX_SSL_CERT_FILE is set it because of a [patch](https://github.com/LnL7/nixpkgs/blob/master/pkgs/development/compilers/go/1.8.nix#L114) that tries to avoid the code that interacts with Security.framework.
If you look at the go binary you can see that it's liked to the pure CF, that's probably what's causing the issue.

```
$ otool -L result/bin/.go-wrapped
result/bin/.go-wrapped:
        /nix/store/vc9p7pwswiwqc1shxwj8w638wh3qfr5c-CF-osx-10.10.5/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 0.0.0, current version 0.0.0)
        /System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/p3aw3a3qx1nxpzz5irk7lbwl3zw9syw3-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/p3aw3a3qx1nxpzz5irk7lbwl3zw9syw3-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/p3aw3a3qx1nxpzz5irk7lbwl3zw9syw3-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 0.0.0, current version 0.0.0)
```

We could fix the binary by patching it there, similar to what we do for dylibs. But that doesn't help projects that use x509 so #24693 is needed for a general solution. I'll see if I can find some time to look at it.
