From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: fix eval when jitSupport is false
Date: Sat, 02 Jan 2027 17:05:05 +0000
Message-ID: <609887.rc5123429812@nixpkgs.nixlore.dev>
In-Reply-To: <609887.patch.72932e6f352a@nixpkgs.nixlore.dev>
References: <609887@nixpkgs.nixlore.dev> <609887.patch.72932e6f352a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609887#discussion_r5123429812
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
> @@ -69,8 +69,12 @@ buildEnv (finalAttrs: {
>        if test.passthru or { } ? "override" then test.passthru.override finalAttrs.finalPackage else test
>      ) postgresql.tests;
>  
> -    withJIT = recurse (_: installedExtensions ++ [ postgresql.jit ]);
> -    withoutJIT = recurse (_: lib.remove postgresql.jit installedExtensions);
> +    withJIT = if postgresql ? jit then recurse (_: installedExtensions ++ [ postgresql.jit ]) else null;

Returning `null` from `.withJIT` seems wrong. I think it's actually *right* to throw an error when using `.withJIT` on a derivation without jit-support, right?
