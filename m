From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bcc: init at git-2016-05-18
Date: Tue, 05 Apr 2016 20:12:31 +0000
Message-ID: <14479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14479
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This is a work in progress**

Opening PR to get some feedback/help.

**Status**: 
- compiles
- have contributed patches upstream, ~~waiting on https://github.com/iovisor/bcc/pull/477~~
- need to test all tools

**Todo**:

Test all tools (on kernel 4.4.6):
- [x] argdist
- [ ] bashreadline
  - does not work, assumes bash is in `/bin/bash`
- [x] biolatency
- [x] biosnoop
- [x] biotop
- [x] bitesize
- [ ] btrfsdist
- [ ] btrfsslower
- [x] cachestat
- [x] dcsnoop
- [x] dcstat
- [x] execsnoop
- [ ] ext4dist
- [ ] ext4slower
- [x] filelife
- [x] fileslower
- [x] filetop
- [x] funccount
- [x] funclatency
- [ ] gethostlatency
- [x] hardirqs
- [x] killsnoop
- [ ] mdflush
  - segfaults
- [ ] memleak
  - requires stackmaps, kernel 4.6+
- [ ] offcputime
  - requires stackmaps, kernel 4.6+
- [x] offwaketime
- [x] oomkill
- [x] opensnoop
- [x] pidpersec
- [x] runqlat
- [x] softirqs
- [x] solisten
- [ ] stackcount
  - requires stackmaps, kernel 4.6+
- [ ] stacksnoop
  - requires stackmaps, kernel 4.6+
- [x] statsnoop
- [x] syncsnoop
- [x] tcpaccept
- [x] tcpconnect
- [x] tcpconnlat
- [x] tcpretrans
- [x] tplist
- [ ] trace
  - library detection fails
- [x] vfscount
- [x] vfsstat
- [x] wakeuptime
- [ ] xfsdist
- [ ] xfsslower
- [ ] zfsdist
- [ ] zfsslower

**Questions**:
- ~~builds off unreleased git commit. What should the nixpkg `version` be?~~

---
###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14479
base-commit: 7d7647dc04080191adaf08a717e92cb794e82a2b
