From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Tue, 21 Apr 2020 18:53:52 +0000
Message-ID: <85636.rc412409675@nixpkgs.nixlore.dev>
In-Reply-To: <85636.rc411774054@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev> <85636.rc411774054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#discussion_r412409675
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
> @@ -137,4 +137,80 @@ self: super:
> [...]
> +     <para>
> +       This overlay uses Intel’s MKL library for both BLAS and LAPACK
> +       interfaces. Note that the same can be accomplished at runtime
> +       using <literal>LD_PRELOAD</literal> of libblas.so.3 and
> +       liblapack.so.3.
> +     </para>
> +   </section>
> + </section>

@matthewbauer So you are saying that putting in an `assert (blas.isILP64)` or `assert (!blas.isILP64)` will automatically build a package with the desired version (instead of just throwing an error)?
