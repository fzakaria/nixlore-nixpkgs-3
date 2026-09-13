From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: add riscv64-linux support
Date: Sun, 13 Sep 2026 09:41:26 +0000
Message-ID: <560645.rc3999300036@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r3999300036
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260913094126.AvCgSz_Y7aWiziXEVklx8SbCTJPPk2NHMaABZ8xeRY0@z>

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -64,7 +64,10 @@
>    icu,
>  
>    # JIT
> -  jitSupport ? stdenv.hostPlatform.canExecute stdenv.buildPlatform,
> +  jitSupport ? (
> +    # LLVM JIT crashes the backend on riscv64 (26/230 regress tests fail)

The PostgreSQL build farm has 5 animals running on riscv64: https://buildfarm.postgresql.org/cgi-bin/show_status.pl - unfortunately, none of them has JIT enabled.

Can you provide more information about the errors you are receiving?
