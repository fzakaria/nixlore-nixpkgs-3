From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Thu, 10 Sep 2026 06:38:13 +0000
Message-ID: <560645.rc3976219111@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r3976219111
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910063813.FQ3p3Ztwpv9Ys_vq1u_E1m9qP2NdOBbjjFUSm_oeKIE@z>

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -64,7 +64,9 @@
>    icu,
>  
>    # JIT
> -  jitSupport ? stdenv.hostPlatform.canExecute stdenv.buildPlatform,
> +  jitSupport ? (
> +    stdenv.hostPlatform.canExecute stdenv.buildPlatform && !stdenv.hostPlatform.isRiscV64
> +  ),

This change has no code comment, no commit message body, no explanation at all.

No.
