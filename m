From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go's interface to macOS's keychain certificate store is currently broken
Date: Mon, 20 Mar 2017 19:08:57 +0000
Message-ID: <24127.c287866045@nixpkgs.nixlore.dev>
In-Reply-To: <24127@nixpkgs.nixlore.dev>
References: <24127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24127#issuecomment-287866045
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"turns out" this is actually caused by https://github.com/NixOS/nixpkgs/issues/12346.
The go binary itself links against both the pure CF and Security.framework, the setup-hook added in https://github.com/NixOS/nixpkgs/pull/22571 only rewrites `dyld`s at the moment.

```
$ otool -L result/bin/go
result/bin/go:
        /nix/store/k471jxzcf357xqwnxxadmknl5hqrh6lx-CF-osx-10.9.5/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 0.0.0, current version 0.0.0)
        /System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/il826qrrls32gjnmcqjlmhxxhrcy5lgz-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/il826qrrls32gjnmcqjlmhxxhrcy5lgz-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/il826qrrls32gjnmcqjlmhxxhrcy5lgz-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 0.0.0, current version 0.0.0)
```
