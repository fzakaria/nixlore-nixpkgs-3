From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kani: init at 0.68.0-unstable-2026-10-12
Date: Wed, 16 Dec 2026 21:41:36 +0000
Message-ID: <596902.c7786693175@nixpkgs.nixlore.dev>
In-Reply-To: <596902@nixpkgs.nixlore.dev>
References: <596902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596902#issuecomment-7786693175
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux, 8292415e1e643dd164cc34bbb6e4c5dbf88bb356, plus the nixpkgs-vet fix:

```diff
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
   pname = "kani";
```

`nix build -f . kani kani.tests.proofs`: exit 0

```
kani> Successfully managed to find version 0.68.0 in the output of the command /nix/store/zza410vlchy0s8s4pyxs5pgcjkxzyq39-kani-0.68.0-unstable-2026-10-12/bin/kani --version
kani-test-proofs> Complete - 2 successfully verified harnesses, 1 failures, 3 total.
```
