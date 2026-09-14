From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Mon, 14 Sep 2026 10:36:37 +0000
Message-ID: <560645.rc4004313240@nixpkgs.nixlore.dev>
In-Reply-To: <560645.rc3999300036@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.rc3999300036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r4004313240
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260914103637.SETtH3M6if9gESvkNyiM-UsVRDKyG9ujpmib4iUD2R4@z>

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -64,7 +64,10 @@
>    icu,
>  
>    # JIT
> -  jitSupport ? stdenv.hostPlatform.canExecute stdenv.buildPlatform,
> +  jitSupport ? (
> +    # LLVM JIT crashes the backend on riscv64 (26/230 regress tests fail)

Hi,

Yes i can retry again.

Best Regards
