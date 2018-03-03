From: "OkIdeal0" <OkIdeal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage: crash on some instructions involving openblas
Date: Sat, 03 Mar 2018 01:31:43 +0000
Message-ID: <36235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36235
X-GitHub-Login: OkIdeal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The recent changes seem to make sage crash when it tries to run some code using openblas (I think).
I installed the sage derivation from the latest github repository.

### Steps to reproduce
In the sage interpreter, run the following
```
sage: fan = NormalFan(lattice_polytope.cross_polytope(3))
sage: fan.dim()
```
sage crashes with the following message:

## Technical details

```
------------------------------------------------------------------------
/nix/store/hiswy06xkmq02xxwhjji24vg0ffp17md-sage-8.1/lib/python2.7/site-packages/cysignals/signals.so(+0x5367)[0x7f1a770ea367]
/nix/store/hiswy06xkmq02xxwhjji24vg0ffp17md-sage-8.1/lib/python2.7/site-packages/cysignals/signals.so(+0x5ef5)[0x7f1a770eaef5]
/nix/store/hiswy06xkmq02xxwhjji24vg0ffp17md-sage-8.1/lib/python2.7/site-packages/cysignals/signals.so(+0x876b)[0x7f1a770ed76b]
/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libpthread.so.0(+0x11dd0)[0x7f1a85ec6dd0]
/nix/store/hiswy06xkmq02xxwhjji24vg0ffp17md-sage-8.1/lib/libopenblas.so.0(dgemm_oncopy+0x4)[0x7f1a6f38d004]
------------------------------------------------------------------------
Attaching gdb to process id 16217.
Cannot find gdb installed
GDB is not installed.
Install gdb for enhanced tracebacks.
------------------------------------------------------------------------
Unhandled SIGILL: An illegal instruction occurred.
This probably occurred because a *compiled* module has a bug
in it and is not properly wrapped with sig_on(), sig_off().
Python will now terminate.
------------------------------------------------------------------------
[1]    16217 illegal hardware instruction  sage

```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2905.c1d9aff56e0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(okideal): `"stable-17.09.3109.48a76ca6f57, unstable-18.03pre130536.51857be0d53"`
 - channels(root): `"nixos-17.09.2905.c1d9aff56e0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36235
