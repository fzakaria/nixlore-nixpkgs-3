From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_23
Date: Fri, 04 Dec 2026 22:29:18 +0000
Message-ID: <562683.c7425993736@nixpkgs.nixlore.dev>
In-Reply-To: <562683@nixpkgs.nixlore.dev>
References: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683#issuecomment-7425993736
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204222918.rRMQgnf4_oCz_LU-Op6YKI1ucJBgG-BSphLtcGVzQTs@z>

okay, some triage on the current state of things based on the latest hydra eval. it looks like on aarch64-darwin, all channel blockers pass when i try building everything [listed here](https://github.com/NixOS/nixpkgs/blob/6b5b271604b170d32c1c73b5e347bf585a5800fd/pkgs/top-level/release.nix#L118). based on the x86_64-linux jobset, the only channel blocker failing is firefox due to the wasi sysroot issues described above.

i also ran a nix-review-tools report based on [the latest eval](https://hydra.nixos.org/eval/1832335?compare=1832225): [out.html](https://github.com/user-attachments/files/35893324/out.html). going through the biggest failures here, along with their dependent failure counts (note that failures may be double-counted across retries, since hydra doesn't track this well):
- [x] perl (6348): flaky
- [x] cmake (6080): flaky
- [x] cargo (4157): flaky
- [x] python313Packages.pybind11 (2729): flaky
- [x] llvm 18-21 (1015): https://github.com/NixOS/nixpkgs/pull/575179 (i didn't cherry-pick this into the hydra eval for rebuild avoidance, but the pr should fix it)
- [ ] geos (980): according to changelog, should be fixed by https://github.com/NixOS/nixpkgs/pull/572832. but even if that pr doesn't make it in time, upstream just [disabled the test partially](https://github.com/libgeos/geos/commit/75c538dc1841a905f0cc771230ce67e405343fb9) so imo we can just do the same if needed
- [x] python3{13,14}Packages.python-memcached (854): flaky
- [x] aws-lc (471): flaky
- [x] protobuf (454): flaky
- [x] python313Packages.pyscard (228): flaky
- [x] taskflow (107): #597802
- [x] libffiReal (72): seems to be fixed by an update to 3.8.3 #597792
- [ ] lldb (68): https://github.com/NixOS/nixpkgs/pull/567008
- [x] python313Packages.pyarrow (67): flaky
- [x] kdePackages.qtwebengine (59): hydra [just segfaulted](https://hydra.nixos.org/build/355900907/log)?? idk, i don't want to build the whole thing on the community builder, but it does get past that point in the build log just fine when i run it there, so i think it's probably a weird flaky bug or something
- [ ] microsoft-gsl (58): TODO
- [x] libiscsi (54): https://github.com/NixOS/nixpkgs/pull/602936
- a looooong tail of failures with <50 rebuilds

(where "flaky" means i was able to build it fine on the community builder. some of them are just flaky tests, some of them are known hydra bugs (e.g. gc races).)

this list might miss things that are stuck behind those flaky failures, and those might be important. but imo we can hash a lot of these out as-needed and trying to frontload them all isn't thaaaat valuable.

so imo, if we can
- get the build fix prs that are open reviewed and merged (see prs that randy linked above and the stuff backlinked to this pr)
- work around the firefox wasi issue, ~~e.g. by pinning llvm 21 for the wasi sysroot~~
   fix at #597728
- ~~figure out why bindgen is generating incorrect code, e.g. [in `gitlab`'s ruby dep](https://hydra.nixos.org/build/353209714/step/4/log)~~
  i'm very silly, the issue is with crates that use bindgen as a *library*, not as a binary. so our bindgen is fine, and for ones that aren't ready in time, we'll simply have to relock them to a newer bindgen

then i'm in favor of calling it "good enough" and hashing out the rest on staging-next and master
