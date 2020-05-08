From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas, mkl: also export unversioned libraries for linux
Date: Fri, 08 May 2020 01:45:03 +0000
Message-ID: <87134.c625583266@nixpkgs.nixlore.dev>
In-Reply-To: <87134@nixpkgs.nixlore.dev>
References: <87134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87134#issuecomment-625583266
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with `mkl` support as well.  I also used a `let` binding to avoid excessively long strings for the shlib file extension lookup.

LGTM now:

```console
$ ls -l $(nix-build -A openblas)/lib/lib*
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/libblas.so -> libopenblasp-r0.3.9.so
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/libblas.so.3 -> libopenblasp-r0.3.9.so
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/libcblas.so -> libopenblasp-r0.3.9.so
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/libcblas.so.3 -> libopenblasp-r0.3.9.so
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/liblapacke.so -> libopenblasp-r0.3.9.so
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/liblapacke.so.3 -> libopenblasp-r0.3.9.so
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/liblapack.so -> libopenblasp-r0.3.9.so
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/liblapack.so.3 -> libopenblasp-r0.3.9.so
-r-xr-xr-x  3 root root 27850664 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/libopenblasp-r0.3.9.so
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/libopenblas.so -> libopenblasp-r0.3.9.so
lrwxrwxrwx 23 root root       22 Dec 31  1969 /nix/store/45bkmkl800030xy3s913sxsmv7s64652-openblas-0.3.9/lib/libopenblas.so.0 -> libopenblasp-r0.3.9.so

$ ls -l $(nix-build -A mkl)/lib/lib*
lrwxrwxrwx 29 root root       12 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libblas.so -> libmkl_rt.so
lrwxrwxrwx 29 root root       12 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libblas.so.3 -> libmkl_rt.so
lrwxrwxrwx 29 root root       12 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libcblas.so -> libmkl_rt.so
lrwxrwxrwx 29 root root       12 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libcblas.so.3 -> libmkl_rt.so
-r-xr-xr-x  8 root root   697489 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libiomp5_db.so
-r-xr-xr-x  8 root root  2315028 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libiomp5.so
-r-xr-xr-x  8 root root   192373 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libiompstubs5.so
lrwxrwxrwx 29 root root       12 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/liblapacke.so -> libmkl_rt.so
lrwxrwxrwx 29 root root       12 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/liblapacke.so.3 -> libmkl_rt.so
lrwxrwxrwx 29 root root       12 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/liblapack.so -> libmkl_rt.so
lrwxrwxrwx 29 root root       12 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/liblapack.so.3 -> libmkl_rt.so
-r-xr-xr-x  8 root root 47925310 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_avx2.so
-r-xr-xr-x  8 root root 65553609 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_avx512_mic.so
-r-xr-xr-x  8 root root 60359069 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_avx512.so
-r-xr-xr-x  8 root root 51230378 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_avx.so
-r-xr-xr-x  8 root root   499559 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_blacs_intelmpi_ilp64.so
-r-xr-xr-x  8 root root   302050 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_blacs_intelmpi_lp64.so
-r-xr-xr-x  8 root root   504799 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_blacs_openmpi_ilp64.so
-r-xr-xr-x  8 root root   307258 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_blacs_openmpi_lp64.so
-r-xr-xr-x  8 root root   499880 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_blacs_sgimpt_ilp64.so
-r-xr-xr-x  8 root root   302339 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_blacs_sgimpt_lp64.so
-r-xr-xr-x  8 root root   169344 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_cdft_core.so
-r-xr-xr-x  8 root root 71510820 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_core.so
-r-xr-xr-x  8 root root 40895803 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_def.so
-r-xr-xr-x  8 root root 10507840 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_gf_ilp64.so
-r-xr-xr-x  8 root root 11218247 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_gf_lp64.so
-r-xr-xr-x  8 root root 25398547 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_gnu_thread.so
-r-xr-xr-x  8 root root 10512146 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_intel_ilp64.so
-r-xr-xr-x  8 root root 11222553 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_intel_lp64.so
-r-xr-xr-x  8 root root 40645032 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_intel_thread.so
-r-xr-xr-x  8 root root 48789719 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_mc3.so
-r-xr-xr-x  8 root root 47256466 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_mc.so
-r-xr-xr-x  8 root root  6592837 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_rt.so
-r-xr-xr-x  8 root root  7725985 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_scalapack_ilp64.so
-r-xr-xr-x  8 root root  7735678 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_scalapack_lp64.so
-r-xr-xr-x  8 root root 22190068 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_sequential.so
-r-xr-xr-x  8 root root 12556013 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_vml_avx2.so
-r-xr-xr-x  8 root root 13763906 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_vml_avx512_mic.so
-r-xr-xr-x  8 root root 12386491 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_vml_avx512.so
-r-xr-xr-x  8 root root 12616795 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_vml_avx.so
-r-xr-xr-x  8 root root  6375214 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_vml_cmpt.so
-r-xr-xr-x  8 root root  6748578 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_vml_def.so
-r-xr-xr-x  8 root root 11355391 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_vml_mc2.so
-r-xr-xr-x  8 root root 11433131 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_vml_mc3.so
-r-xr-xr-x  8 root root 11386740 Dec 31  1969 /nix/store/7s1k6wazbvynzf5hfpr4fli7l6z4w379-mkl-2020.1.217/lib/libmkl_vml_mc.so
```
