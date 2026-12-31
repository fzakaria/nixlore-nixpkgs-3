From: "brianegge" <brianegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esbmc: init at 8.5
Date: Thu, 31 Dec 2026 15:43:35 +0000
Message-ID: <570846.c8258549945@nixpkgs.nixlore.dev>
In-Reply-To: <570846@nixpkgs.nixlore.dev>
References: <570846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570846#issuecomment-8258549945
X-GitHub-Login: brianegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in this package, and I can offer to add support for aarch64.

Test results, x86_64-linux, c121ba31929c, Nix 2.36.1, `sandbox = true`, `sandbox-fallback = false`:
```
nix build .#esbmc                                      ok
esbmc --version                                        ESBMC version 8.5.0 64-bit x86_64 linux

upstream v8.5 regression tests, 95 sampled             pass  fail
  this PR                                                91     4
  official v8.5 linux binary                             94     1

FAIL (both)     esbmc/symex_ssa_00_probe               sampling error: included file not in sample
FAIL (PR only)  k-induction/neural_softsign_w4_fnptr   --32: SIGABRT in z3_convt::mk_smt_fpbv_rm
FAIL (PR only)  cpp/github_6310_typeid_dynamic_fail    Z3 sort mismatch; official binary also aborts with --z3
FAIL (PR only)  cpp/github_3897                        --mix-cpp-host-headers: 'version' file not found
```
Reproducer for the `--32` abort:
```c
float nondet_float(void);
int main(void){float x=nondet_float();__ESBMC_assume(x>1.0f&&x<2.0f);float y=x+1.0f;__ESBMC_assert(y>1.0f,"gt");return 0;}
```
```
                      esbmc f32.c --z3           esbmc f32.c --z3 --32
this PR               VERIFICATION SUCCESSFUL    Aborted (134)
official v8.5         VERIFICATION SUCCESSFUL    VERIFICATION SUCCESSFUL
```
Disclosure: tests were run and results compiled with Claude Code.
