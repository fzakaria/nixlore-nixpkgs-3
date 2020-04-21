From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Tue, 21 Apr 2020 16:39:06 +0000
Message-ID: <85636.rc412313886@nixpkgs.nixlore.dev>
In-Reply-To: <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev> <85636.patch.3c41d6151402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#discussion_r412313886
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
> @@ -211,6 +211,44 @@ self: super:
> [...]
> +       <literal>mkl</literal> will use Intel’s <literal>iomp</literal>
> +       implementation if no other is specified, but this is a
> +       runtime-only dependency and binary compatible with the LLVM
> +       implementation. To use that one instead, Intel recommends users
> +       set it with <literal>LD_PRELOAD</literal>. Note that
> +       <literal>mkl</literal> is only available on
> +       <literal>x86_64-linux</literal> and
> +       <literal>x86_64-darwin</literal>. Moreover, Hydra is not build

```suggestion
       <literal>x86_64-darwin</literal>. Moreover, Hydra is not building
```
