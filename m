From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: init at 3.0.100
Date: Sat, 19 Oct 2019 16:55:30 +0000
Message-ID: <69392.c544172060@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392#issuecomment-544172060
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck with ``buildFHSUserEnv``. Trying to compile a simple application fails with:
```
** Message: 18:44:30.259: Requires Linux version >= 3.19 built with CONFIG_USER_NS

** (process:45397): ERROR **: 18:44:30.263: main: unshare: No space left on device
fish: Job 3, “dotnet build” terminated by signal SIGTRAP (Trace or breakpoint trap)
```
Ref. https://github.com/juselius/nixpkgs/blob/dotnet-sdk-3/pkgs/development/compilers/dotnet/sdk/3-fhs.nix.
