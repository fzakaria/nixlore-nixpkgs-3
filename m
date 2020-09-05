From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sat, 05 Sep 2020 07:13:02 +0000
Message-ID: <41340.c687564429@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-687564429
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also running into this problem, with `gst_all_1.gst-plugins-bad` on darwin: https://hydra.nixos.org/build/123830272
> 
> ```
> Sanity check compile stderr:
> /nix/store/jhfr9mqrjjc1nfjrnjwb8sl889aj8lj9-clang-wrapper-7.1.0/bin/clang: line 194: /nix/store/mgh4h96hhxgd1szm9zfy57pijh931vmx-clang-7.1.0/bin/clang: Argument list too long
> 
> -----
> 
> meson.build:1:0: ERROR: Compiler clang can not compile programs.
> ```
> 
> I don't know if that is the problem, but PKG_CONFIG_PATH contains 142 items and 10706 characters.
> Every item is duplicated once, `sort -u | wc -l` gives back 71 items.
> 
> `NIX_CFLAGS_COMPILE_FOR_BUILD` is 30330 characters and everything is included three times.
> 
> I have not tried the script above yet, but I'm not sure if it will help, since it seems to filter other things.
> 
> **Edit:** After trying the build in a nix-shell with `NIX_DBG=1`, I see that the total number of arguments that are passed is 1594, with a total of 77316 characters. I don't know what the limit is on mac.
> 
> The final argument list sent to `clang` has 5 copies of everything, so `sort -u` gives 210 arguments, instead of 1003 arguments (after merging paired arguments like `-iframework /nix/...` into single arguments).
> 
> **Edit 2:** The limit on my mac seems to be 262117 characters, so I don't know why it failed. I may be missing something.

I'm running into exactly the same problem, do you have any progress here?
