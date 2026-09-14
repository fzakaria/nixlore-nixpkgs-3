From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Mon, 14 Sep 2026 14:17:07 +0000
Message-ID: <560645.rc4006103823@nixpkgs.nixlore.dev>
In-Reply-To: <560645.rc3999300036@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.rc3999300036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r4006103823
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260914141707.mhMXOMQVOyPQxBi8QRiWH9vFHMtnvIixzUJoshTkX8A@z>

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -64,7 +64,10 @@
>    icu,
>  
>    # JIT
> -  jitSupport ? stdenv.hostPlatform.canExecute stdenv.buildPlatform,
> +  jitSupport ? (
> +    # LLVM JIT crashes the backend on riscv64 (26/230 regress tests fail)

Hi,

Have retry 4 times again and JIT fail if tests is enable.
Also have check https://buildfarm.postgresql.org/cgi-bin/show_log.pl?nm=copperhead&dt=2026-09-14%2008%3A28%3A31
And JIT is not enable as you told me.
Also have see : https://github.com/llvm/llvm-project/issues/106203 I'm not sure if it's related.
If you can look at debian : 

https://packages.debian.org/sid/postgresql-18-jit (No riscv64)
https://packages.debian.org/sid/postgresql-18 (Have riscv64)

```
postgresql> # 26 of 230 tests failed.
postgresql> # The differences that caused some tests to fail can be viewed in the file "/build/source/src/test/regress/regression.diffs".
postgresql> # A copy of the test summary that you see above is saved in the file "/build/source/src/test/regress/regression.out".
postgresql> make[2]: *** [GNUmakefile:98: check] Error 1
postgresql> make[2]: Leaving directory '/build/source/src/test/regress'
postgresql> make[1]: *** [Makefile:42: check-regress-recurse] Error 2
postgresql> make[1]: *** Waiting for unfinished jobs....
```

I do not recommend bypassing the JIT tests for riscv64 since compilation does not fail without them but rather not enabling it by default for riscv64.

Best Regards
