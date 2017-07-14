From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcsh: test suite failure
Date: Fri, 14 Jul 2017 20:55:27 +0000
Message-ID: <27134.c315465513@nixpkgs.nixlore.dev>
In-Reply-To: <27134@nixpkgs.nixlore.dev>
References: <27134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27134#issuecomment-315465513
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failure is still present in master.

@peti Are you building with sandboxes enabled?

```
unpacking sources
unpacking source archive /nix/store/nyrpa13g48lcdnj2lfyzaaqcq2azlhy8-vcsh-36a7cedf196793a6d99f9d3ba2e69805cfff23ab-src
source root is vcsh-36a7cedf196793a6d99f9d3ba2e69805cfff23ab-src
patching sources
applying patch /nix/store/3cn6vn8xpz2skjw8xq1lwjkda4dkyz16-222.patch
patching file vcsh
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/1vcp949ka9qnyp6dfv4s9pgjda57vk4x-bash-4.4-p12/bin/bash    
t/000-tear-env.t ... skipped: No need to tear down previous env.
t/001-setup-env.t .. ok
fatal: Could not make /tmp/nix-build-vcsh-1.20170226.drv-0/vcsh-36a7cedf196793a6d99f9d3ba2e69805cfff23ab-src/t/etc/.vcsh_home/.config/vcsh/repo.d/test1.git/hooks/ writable by group
fatal: not in a git directory
fatal: not in a git directory
fatal: not in a git directory
fatal: not in a git directory

#   Failed test at t/100-init.t line 21.
fatal: Not a git repository: '/tmp/nix-build-vcsh-1.20170226.drv-0/vcsh-36a7cedf196793a6d99f9d3ba2e69805cfff23ab-src/t/etc/.vcsh_home/.config/vcsh/repo.d/test1.git'

#   Failed test at t/100-init.t line 29.

#   Failed test at t/100-init.t line 30.

#   Failed test at t/100-init.t line 31.

#   Failed test at t/100-init.t line 33.

#   Failed test at t/100-init.t line 34.

#   Failed test at t/100-init.t line 35.

#   Failed test at t/100-init.t line 37.

#   Failed test at t/100-init.t line 38.

#   Failed test at t/100-init.t line 39.

#   Failed test at t/100-init.t line 40.

#   Failed test at t/100-init.t line 41.

#   Failed test at t/100-init.t line 42.

#   Failed test at t/100-init.t line 43.

#   Failed test at t/100-init.t line 44.

#   Failed test at t/100-init.t line 45.

#   Failed test at t/100-init.t line 47.

#   Failed test at t/100-init.t line 49.

#   Failed test at t/100-init.t line 50.

#   Failed test at t/100-init.t line 52.

#   Failed test at t/100-init.t line 53.
# Looks like you failed 21 tests of 24.
t/100-init.t ....... 
Dubious, test returned 21 (wstat 5376, 0x1500)
Failed 21/24 subtests 
fatal: Not a git repository: '/tmp/nix-build-vcsh-1.20170226.drv-0/vcsh-36a7cedf196793a6d99f9d3ba2e69805cfff23ab-src/t/etc/.vcsh_home/.config/vcsh/repo.d/test1.git'
fatal: Not a git repository: '/tmp/nix-build-vcsh-1.20170226.drv-0/vcsh-36a7cedf196793a6d99f9d3ba2e69805cfff23ab-src/t/etc/.vcsh_home/.config/vcsh/repo.d/test1.git'

#   Failed test 'Adding a file works'
#   at t/300-add.t line 27.
fatal: Not a git repository: '/tmp/nix-build-vcsh-1.20170226.drv-0/vcsh-36a7cedf196793a6d99f9d3ba2e69805cfff23ab-src/t/etc/.vcsh_home/.config/vcsh/repo.d/test1.git'

#   Failed test 'Terse output works'
#   at t/300-add.t line 34.
# Looks like you failed 2 tests of 2.
t/300-add.t ........ 
Dubious, test returned 2 (wstat 512, 0x200)
Failed 2/2 subtests 
fatal: Not a git repository: '/tmp/nix-build-vcsh-1.20170226.drv-0/vcsh-36a7cedf196793a6d99f9d3ba2e69805cfff23ab-src/t/etc/.vcsh_home/.config/vcsh/repo.d/test1.git'
t/950-delete.t ..... ok
t/999-tear-env.t ... ok

Test Summary Report
-------------------
t/100-init.t     (Wstat: 5376 Tests: 24 Failed: 21)
  Failed tests:  2, 4-6, 8-24
  Non-zero exit status: 21
t/300-add.t      (Wstat: 512 Tests: 2 Failed: 2)
  Failed tests:  1-2
  Non-zero exit status: 2
Files=6, Tests=31,  1 wallclock secs ( 0.05 usr  0.01 sys +  0.47 cusr  0.20 csys =  0.73 CPU)
Result: FAIL
make: *** [Makefile:48: test] Error 1
```
