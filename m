From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Fri, 18 Dec 2026 10:07:40 +0000
Message-ID: <602133.c7837201242@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#issuecomment-7837201242
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218100740.w0uCGy2XLoFMMvf6rKSP6yRbj8U_jS4mhgmOuw4c5H0@z>

The nixosTests.optee run timed out at 300s waiting for the VM to boot (never even reaching `xtest`), which is already happening on Hydra `master` too (6 of the last 7 fresh runs failed at ~303–313s, e.g. [357407707](https://hydra.nixos.org/build/357407707), and the one pass [353997098](https://hydra.nixos.org/build/353997098) barely booted in 296s).

Even if we squeeze boot back under 300s, a TCG VM test this fragile is a pain to keep working while burning CI/Hydra resources, and adding `xtest` on top makes that worse.

Could we drop the `nixosTests.optee: run xtest` commit from this PR? Everything else looks ready (`pkgsCross.riscv64.opteeQemuRiscv64` built fine too).
