From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Tue, 21 Apr 2020 16:13:11 +0000
Message-ID: <85636.rc412300340@nixpkgs.nixlore.dev>
In-Reply-To: <85636.rc411774054@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev> <85636.rc411774054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#discussion_r412300340
X-GitHub-Login: matthewbauer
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

Updated the documentation based on this. Let me know if anything more is needed.

> What needs to be done to ensure this? I guess that assert (blas.is64bit) ... is only a safeguard, not the selector?

Yes - right now assert is the only good way to do this. By default, LP64 should be used for compatibility, with ILP64 carrying the assertion. Perhaps there is a better way to handle this?
