From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Sun, 11 Oct 2015 22:09:33 +0000
Message-ID: <2281.c147250626@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-147250626
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the patches: https://github.com/NixOS/nixpkgs/compare/master...Mathnerd314:deterministic-patches?expand=1

Skipped:
- These looked like they were random untested changes:
  - python 2.7.7 updates to deterministic builds. 
  - Make python 2.7 deterministic.
  - Make syslinux deterministic.
  - Disable useFakeTime for smartmontools.
  - Set useFakeTime on a set of derivations.
  - Make smartmontools deterministic.
  - Add useFakeTime for python, groff, kernel.
  - perl-modules: Do not create perllocal.pod, for determinism.
  - Set the linux kernel timestamp properly.
- Not patching elf binaries result in non-deterministic builds.
  - This seemed like it could just be a separate PR
- Change some fixed timestamp to != (time_t)0
  - unclear why these are needed, I did miss [a line](https://github.com/NixOS/nixpkgs/compare/master...Mathnerd314:deterministic-patches?expand=1#diff-d7a2c5af155053e8777a9719c870507fL102) though
- Add a fake date utility together with setup.
  - I think just adding a date thing to buildInputs should work
- Remove dates from kernel 3.10.35
  - Ancient kernel, I don't care about it
- Add atomic-ops package.
  - already packaged
- Use real address for **DATE** and **TIME**.
  - this went to gcc_wrapper_old; I think current gcc wrapper patches these just fine
- these should be fixed by just using a fake date utility:
  - Make openssl deterministic. 
  - Improve determinism for libgcrypt, libgpg-error, and busybox.
  - Make perl 5.16 binary deterministic.
  - Fix date in version string.
