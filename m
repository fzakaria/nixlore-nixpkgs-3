From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] binutils, build-fhs-userenv: make use of ld fallback
Date: Mon, 08 Jun 2020 07:10:55 +0000
Message-ID: <59595.c640412817@nixpkgs.nixlore.dev>
In-Reply-To: <59595@nixpkgs.nixlore.dev>
References: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-640412817
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Your patch seems quite huge and I imagine the longterm costs of maintaining it will be higher compared to the solution proposed in the current PR. Also it introduces a new environment variable which I feel is unnecessary.
A fallback mechanism is already built into ld-linux. It has just been disabled by the nix community. So why create a totally new mechanism if we can just enable the builtin mechanism (which is what this PR does as far as i understand).

Am I not seeing something here? Please let me know.

I'd like to help and bring this topic to an end. It seems to be around since years, with several different PRs which all are stale.

@timokau I rebased this PR onto unstable and the build fails with:
`
/build/build/./gcc/xgcc -B/build/build/./gcc/ -xc++ -nostdinc /dev/null -S -o /dev/null -fself-test=../../gcc-9.3.0/gcc/testsuite/selftests
/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/bash: /build/build/./gcc/xgcc: No such file or directory
`
Any idea what could go wrong?
