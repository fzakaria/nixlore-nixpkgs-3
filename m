From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Wed, 09 Aug 2017 07:25:39 +0000
Message-ID: <24944.c321175692@nixpkgs.nixlore.dev>
In-Reply-To: <24944@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#issuecomment-321175692
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`help2man`:
```
Builder called die: Cannot wrap  because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/rp2928gdi9x9n8ragk7804nf4msmhrr8-hook/nix-support/setup-hook
36 makeWrapper /nix/store/rp2928gdi9x9n8ragk7804nf4msmhrr8-hook/nix-support/setup-hook
143 wrapProgram /nix/store/rp2928gdi9x9n8ragk7804nf4msmhrr8-hook/nix-support/setup-hook
73 _callImplicitHook /nix/store/0ifjmsk5s6nqxz5wlkb2c78xf1213dkc-stdenv/setup
86 _eval /nix/store/0ifjmsk5s6nqxz5wlkb2c78xf1213dkc-stdenv/setup
36 runHook /nix/store/0ifjmsk5s6nqxz5wlkb2c78xf1213dkc-stdenv/setup
821 installPhase /nix/store/0ifjmsk5s6nqxz5wlkb2c78xf1213dkc-stdenv/setup
977 genericBuild /nix/store/0ifjmsk5s6nqxz5wlkb2c78xf1213dkc-stdenv/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for ‘/nix/store/dy9xw4d9swsj5ynjkw2q2snz5n01hn3v-help2man-1.47.4.drv’ failed with exit code 1
error: build of ‘/nix/store/dy9xw4d9swsj5ynjkw2q2snz5n01hn3v-help2man-1.47.4.drv’ failed

```
https://nix-cache.s3.amazonaws.com/log/dy9xw4d9swsj5ynjkw2q2snz5n01hn3v-help2man-1.47.4.drv
