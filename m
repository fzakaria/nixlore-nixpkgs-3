From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lxd: 3.13 -> 3.18
Date: Wed, 02 Oct 2019 10:17:33 +0000
Message-ID: <70209.c537430031@nixpkgs.nixlore.dev>
In-Reply-To: <70209@nixpkgs.nixlore.dev>
References: <70209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70209#issuecomment-537430031
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I included your feedback regarding the `out` thing. Didn't knew that before, thanks for educating me! Regarding the (missing?) `x` of the `.so` files, I'm conflicted. A quick research left me here:
+ `.so` do not have to be executable to be used by linker/`ldd`
+ some are executable
+ `glibc`s `libc.so.6` for example is executable, for the purpose of outputting some information about itself
+ `libco.so.0.1.0` segfaults if ran on its own
+ Funnily, the `libraft.so` which is executable segfaults when ran __too__

So my conclusion here is that it would be the best to let the executability flag just as it came from the 3rd party in this case. It probably doesn't brake something and keeping close to upstream feels best.
