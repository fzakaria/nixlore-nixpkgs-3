From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Thu, 10 Sep 2026 07:05:52 +0000
Message-ID: <560645.rc3976417875@nixpkgs.nixlore.dev>
In-Reply-To: <560645.rc3976219111@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.rc3976219111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r3976417875
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910070552.UJfnlNo9CyMp8omD7Ev4qQakWRVebfaU9ewG4fOHkc8@z>

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -64,7 +64,9 @@
>    icu,
>  
>    # JIT
> -  jitSupport ? stdenv.hostPlatform.canExecute stdenv.buildPlatform,
> +  jitSupport ? (
> +    stdenv.hostPlatform.canExecute stdenv.buildPlatform && !stdenv.hostPlatform.isRiscV64
> +  ),

Hi,

Sorry for forgetting.

Best Regards
