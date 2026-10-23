From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Fri, 23 Oct 2026 20:28:55 +0000
Message-ID: <560645.rc4363950539@nixpkgs.nixlore.dev>
In-Reply-To: <560645.rc3999300036@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.rc3999300036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r4363950539
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023202855.DX1SYOKPJP4K1taVUXFyQOBWp0RpbsJ33DkCJHOJmTk@z>

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -64,7 +64,10 @@
>    icu,
>  
>    # JIT
> -  jitSupport ? stdenv.hostPlatform.canExecute stdenv.buildPlatform,
> +  jitSupport ? (
> +    # LLVM JIT crashes the backend on riscv64 (26/230 regress tests fail)

Dedicated PR : https://github.com/NixOS/nixpkgs/pull/577739
