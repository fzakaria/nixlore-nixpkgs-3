From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Mon, 30 Oct 2017 17:21:44 +0000
Message-ID: <30670.c340518973@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-340518973
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip @LnL7! But isn't the behaviour I am getting a bug nonetheless? it seems to be correct when I use an older `<nixpkgs>`, this is what I get with `d0d905668c010b65795b57afdf7f0360aac6245b` (**good**):
```
NIX_CXXSTDLIB_COMPILE= -isystem /nix/store/k4gavkplcyqyd29gp6fd9gain0p2cciz-libc++-4.0.1/include/c++/v1
```
This is what I get with `<nixpkgs>` from revision `0e4be9e5f07c8688abaf3f06b6976a662b993ac7` (**broken**)
```
NIX_CXXSTDLIB_COMPILE= -isystem /nix/store/jy2nwdl03d20wnjk7hrfksqazx46b2wg-libc++-4.0.1/include/c++/v1-isystem /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0 -isystem /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0/x86_64-unknown-linux-gnu
```
Or am I misunderstanding something else?
