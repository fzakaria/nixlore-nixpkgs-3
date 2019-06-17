From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 0.0.4 -> 0.0.7
Date: Mon, 17 Jun 2019 23:49:59 +0000
Message-ID: <63217.c502891648@nixpkgs.nixlore.dev>
In-Reply-To: <63217@nixpkgs.nixlore.dev>
References: <63217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63217#issuecomment-502891648
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that this works okay for me on macOS, but also that it is unpure:

```
$ file ~/Library/Caches/bazelisk/bin/bazel-0.27.0-darwin-x86_64
/Users/elasticdog/Library/Caches/bazelisk/bin/bazel-0.27.0-darwin-x86_64: Mach-O 64-bit executable x86_64

$ otool -L ~/Library/Caches/bazelisk/bin/bazel-0.27.0-darwin-x86_64
/Users/elasticdog/Library/Caches/bazelisk/bin/bazel-0.27.0-darwin-x86_64:
        /usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 400.9.4)
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1570.15.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1252.250.1)
        /System/Library/Frameworks/Foundation.framework/Versions/C/Foundation (compatibility version 300.0.0, current version 1570.15.0)
        /usr/lib/libobjc.A.dylib (compatibility version 1.0.0, current version 228.0.0)
```

Looks like we should to tweak things to not link to the system libraries?
