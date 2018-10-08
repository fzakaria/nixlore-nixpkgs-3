From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, but disable parallel builds on that arch.
Date: Mon, 08 Oct 2018 16:06:37 +0000
Message-ID: <47901.c427891251@nixpkgs.nixlore.dev>
In-Reply-To: <47901@nixpkgs.nixlore.dev>
References: <47901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47901#issuecomment-427891251
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @franckrasolo, 

I also inferred from that comment on the GHC Trac that this is probably a memory ordering bug that only manifests on out-of-order cores. I'm currently using the NixOS community `aarch64` builder, which is, according to @grahamc's comment [here](https://discourse.nixos.org/t/new-aarch64-and-armv7l-linux-omg-builders/1010), a [Hi1616](https://en.wikichip.org/wiki/hisilicon/hi16xx/hi1616). According to WikiChip, that CPU is based on Cortex-A72 IP and would probably be vulnerable to the bug.

Re: Cachix, I may be interested in that, but I'd prefer to get the official NixOS Hydra building `haskellPackages` for `aarch64` now that this fix is in master. In fact, as of trunk evaluation 1482713, you can see that the official Hydra is now trying to build Haskell stuff on `aarch64`:

https://hydra.nixos.org/eval/1482713#tabs-new

Unfortunately, as you can see from [here](https://hydra.nixos.org/build/82539913/nixlog/1/tail), GHC 8.4.3 didn't finish, because the build ran out of time in stage1. It looks like the Hydra gives up on a job after 10 hours, but maybe we can convince the admins to bump that for `aarch64` builds in the interest of generating a working GHC.

Anyway, let's circle back on this in a week or so after we've given the Hydra admins time to consider the impact of this commit on the `aarch64` builder workload.
