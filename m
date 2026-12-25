From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshell: 0.0.116 -> 0.1.7
Date: Fri, 25 Dec 2026 12:51:22 +0000
Message-ID: <569334.c8066734848@nixpkgs.nixlore.dev>
In-Reply-To: <569334@nixpkgs.nixlore.dev>
References: <569334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569334#issuecomment-8066734848
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up for rebasing this after #599203 (`z3`: 5.4.1 -> 5.5.0): `openshell` `0.1.x` fails `checkPhase` on `crates/openshell-prover/tests/runtime_parity.rs` (`endpoint_selector_single_star_crosses_path_separators`) against Z3 5.5.0:

```
runtime expansion must exceed the boundary: Inconclusive(ReasonEvidence { code: SolverUnknown, reason: "smt tactic failed to show goal to be sat/unsat (incomplete (theory nseq))" })
```

Z3 5.5.0 replaced `theory_seq` with `theory_nseq`, which returns `unknown` on a satisfiable path-containment query that Z3 5.4.1 solves as `sat`. Filed upstream at https://github.com/Z3Prover/z3/issues/12280 (still reproduces on Z3 [Nightly](https://github.com/Z3Prover/z3/releases/tag/Nightly) [`b79f20fc61`](https://github.com/Z3Prover/z3/commit/b79f20fc61d045371c3130208c5599d36b771be7)).

Disabling checks would mask a real runtime prover regression under Z3 5.5.0, so until upstream Z3 fixes it, `openshell` needs `z3` pinned to `5.4.1` (for example via `z3.overrideAttrs` as in https://github.com/Bad3r/nixpkgs/commit/e81179bb47799b3cf453db5219925383d5cf1d78).
