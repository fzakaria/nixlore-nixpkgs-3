From: "Xaltonon" <Xaltonon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang++ works in nix-shell, but doesn't when installed into the user profile
Date: Fri, 10 Aug 2018 07:15:38 +0000
Message-ID: <44860.c411997234@nixpkgs.nixlore.dev>
In-Reply-To: <44860@nixpkgs.nixlore.dev>
References: <44860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44860#issuecomment-411997234
X-GitHub-Login: Xaltonon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By comparing the environment variables of the shell and my user profile, I was able to narrow the problem down to two environment variables being missing from my user profile:

```
NIX_TARGET_CXXSTDLIB_COMPILE= -isystem /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/include/c++/7.3.0 -isystem /nix/store/5d2njc16vdwq5ivc8y53cdlr63vmbzpf-gcc-7.3.0/include/c++/7.3.0/x86_64-unknown-linux-gnu
NIX_CC_WRAPPER_x86_64_unknown_linux_gnu_TARGET_TARGET=1
```

Using these fixes the problem, though I don't know why clang's wrapper isn't setting them up properly.
