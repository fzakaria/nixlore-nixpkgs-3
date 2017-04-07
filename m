From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Fri, 07 Apr 2017 03:12:50 +0000
Message-ID: <24697.c292416146@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-292416146
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Clang doesn't use the same default search paths on Linux and Darwin.

Check the code for Linux here: https://github.com/llvm-mirror/clang/blob/be15c6a8274d96827ac707e5075118d4c376940f/lib/Driver/ToolChains.cpp#L4272

```c++
  addPathIfExists(D, SysRoot + "/lib", Paths);
  addPathIfExists(D, SysRoot + "/usr/lib", Paths);
```
