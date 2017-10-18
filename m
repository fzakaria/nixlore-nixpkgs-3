From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Wed, 18 Oct 2017 17:26:24 +0000
Message-ID: <18995.c337665410@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-337665410
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If is has seen -O0 or -O1, it should fail with an error message like:

I agree that it's better to fail loudly instead of silently changing flags.  But it won't solve this issue: either way using gcc outside of nixpkgs is broken.  `nix-shell -p gcc --run "gcc -O0 foo.c"` should work and call `gcc` with the `-O0` flag and no further optimization.  I really expect this to just work when developing C/C++ code.

IMHO stdenv and the standalone gcc/clang attributes should use different wrappers.  stdenv should have hardening enabled by default, and fail with `-O0` as you suggested.  The standalone attributes should use the minimal wrapper that is necessary to compile programs, but not enable hardening.  In this setup, you can still use `nix-shell -A` to troubleshoot a regular build since it would use the stdenv wrapper.
