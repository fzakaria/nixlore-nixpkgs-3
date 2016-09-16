From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix cycle in bin output
Date: Fri, 16 Sep 2016 22:38:37 +0000
Message-ID: <18605.c247724794@nixpkgs.nixlore.dev>
In-Reply-To: <18605@nixpkgs.nixlore.dev>
References: <18605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18605#issuecomment-247724794
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Indeed, I wonder if we can implement something similar for `Mach-O` binaries.

I discovered this by comparing `otool -L` with `otool -l`, this shows that the binary includes an rpath that is not used.

```
Load command 14
          cmd LC_RPATH
      cmdsize 80
         path /nix/store/siklh16c8fwfk2sm99wx2l5dxagizc2z-go1.7-fzf-0.13.5/lib (offset 12)
```

```
        /nix/store/cikq9bqcdkp4nh3w7kj7hp1jyydd257j-ncurses-5.9/lib/libncursesw.5.dylib (compatibility version 5.0.0, current version 5.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1258.1.0)
```
