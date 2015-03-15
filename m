From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake does not build libraries with fully-specified install name (Darwin)
Date: Sun, 15 Mar 2015 21:07:39 +0000
Message-ID: <6821.c81241158@nixpkgs.nixlore.dev>
In-Reply-To: <6821@nixpkgs.nixlore.dev>
References: <6821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6821#issuecomment-81241158
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, if anyone on Darwin wants to verify that this is indeed an issue, try checking the install name of a cmake-built package, such as `ilbc` for instance:

```
$ nix-build -A ilbc
$ otool -D result/lib/libilbc.dylib
```

The second command above will output `libilbc.dylib` as the install name, which is the problem I'm referring to. This install name means that executables can only load this library if they're in the same directory as the library.
