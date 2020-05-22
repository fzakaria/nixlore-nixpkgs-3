From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: 10.0.0 -> 10.0.1
Date: Fri, 22 May 2020 11:43:19 +0000
Message-ID: <88248.c632649586@nixpkgs.nixlore.dev>
In-Reply-To: <88248@nixpkgs.nixlore.dev>
References: <88248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88248#issuecomment-632649586
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks for doing this! Do you get different results with 10.0.0? (It is okay to say "don't know" then I'll try it locally.)
Hey, I just tried, with `shards` giving me this tail:
```
CMake Generate step failed.  Build files cannot be regenerated correctly.
builder for '/nix/store/vm1zqvr0rcjy83a2qg2xnhxix76122mn-compiler-rt-10.0.1rc1.drv' failed with exit code 1
cannot build derivation '/nix/store/8pwnwbb3w53jxdlw0swy1wcp7ynr2444-clang-wrapper-10.0.1rc1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xnadl4s96ffznb4gcxj84p5gnywxap3a-crystal-0.34.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x8vprmg4w9xaxpdjj68dl6wvg2680sxy-shards-0.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x8vprmg4w9xaxpdjj68dl6wvg2680sxy-shards-0.10.0.drv' failed
```
I bet this is #87528. When will that be out of `staging`?
