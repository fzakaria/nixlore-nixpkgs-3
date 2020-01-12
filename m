From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htslib: 1.9 -> 1.10.2
Date: Sun, 12 Jan 2020 04:11:42 +0000
Message-ID: <77104.c573380352@nixpkgs.nixlore.dev>
In-Reply-To: <77104@nixpkgs.nixlore.dev>
References: <77104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77104#issuecomment-573380352
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` output:
```
error: build of '/nix/store/vsadprs0dwclbfpljjbz0qxv5if0667p-python3.7-numexpr-2.7.0.drv' failed: builder for '/nix/store/vsadprs0dwclbfpljjbz0qxv5if0667p-python3.7-numexpr-2.7.0.drv' failed with exit code 1
builder for '/nix/store/vsadprs0dwclbfpljjbz0qxv5if0667p-python3.7-numexpr-2.7.0.drv' failed with exit code 1; last 10 log lines:
    File "<__array_function__ internals>", line 6, in linspace
    File "/nix/store/9jl7rqxx2x5y8x2nv5h6zi93x6aw97v7-python3.7-numpy-1.18.0/lib/python3.7/site-packages/numpy/core/function_base.py", line 121, in linspace
      .format(type(num)))
  TypeError: object of type <class 'float'> cannot be safely interpreted as an integer.
  
  ----------------------------------------------------------------------
  Ran 5522 tests in 4.476s
  
  FAILED (errors=2)
  builder for '/nix/store/vsadprs0dwclbfpljjbz0qxv5if0667p-python3.7-numexpr-2.7.0.drv' failed with exit code 1
cannot build derivation '/nix/store/r6h7dax13cwn9aknhcccj4f94ym257nc-python3.7-tables-3.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3fw21q0g56a9pcvd6cj9w91knxbyk19k-python3.7-pandas-0.25.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/cbmq8xm0bjrn0h28qcd9x4nhx0ppnq8f-python3.8-numexpr-2.7.0.drv' failed: builder for '/nix/store/cbmq8xm0bjrn0h28qcd9x4nhx0ppnq8f-python3.8-numexpr-2.7.0.drv' failed with exit code 1
builder for '/nix/store/cbmq8xm0bjrn0h28qcd9x4nhx0ppnq8f-python3.8-numexpr-2.7.0.drv' failed with exit code 1; last 10 log lines:
    File "<__array_function__ internals>", line 5, in linspace
    File "/nix/store/rb86lhk2zhvjw41j7jnh4b1s7w5kpshd-python3.8-numpy-1.18.0/lib/python3.8/site-packages/numpy/core/function_base.py", line 119, in linspace
      raise TypeError(
  TypeError: object of type <class 'float'> cannot be safely interpreted as an integer.
  
  ----------------------------------------------------------------------
  Ran 5522 tests in 4.402s
  
  FAILED (errors=2)
  builder for '/nix/store/cbmq8xm0bjrn0h28qcd9x4nhx0ppnq8f-python3.8-numexpr-2.7.0.drv' failed with exit code 1
cannot build derivation '/nix/store/m65fdqfba2aaja6dznkw5zzxq3gr224i-python3.8-tables-3.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/79wrcs2ppf13lsz1x4wpc2cl9g3a320i-python3.8-pandas-0.25.3.drv': 2 dependencies couldn't be built
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
cannot build derivation '/nix/store/30v2qli6q7bd5ivpmwb3dl1ayrcsvv2l-python3.7-scikit-bio-0.5.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z49xhzrsfkppcwq7g7a391ks35k76pzv-delly-0.8.1.drv' failed: builder for '/nix/store/z49xhzrsfkppcwq7g7a391ks35k76pzv-delly-0.8.1.drv' failed with exit code 2
builder for '/nix/store/z49xhzrsfkppcwq7g7a391ks35k76pzv-delly-0.8.1.drv' failed with exit code 1; last 10 log lines:
  src/merge.h:330:24: warning: ignoring return value of 'int bcf_hdr_set_samples(bcf_hdr_t*, const char*, int)', declared with attribute warn_unused_result [-Wunused-result]
    330 |     bcf_hdr_set_samples(hdr[file_c], NULL, false); // Do not read the sample information
        |     ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~
  In file included from src/delly.cpp:40:
  src/merge.h: In function 'void torali::mergeBCFs(torali::MergeConfig&, const std::vector<boost::filesystem::path>&)':
  src/merge.h:592:16: warning: ignoring return value of 'int bcf_hdr_write(htsFile*, bcf_hdr_t*)', declared with attribute warn_unused_result [-Wunused-result]
    592 |   bcf_hdr_write(fp, hdr_out);
        |   ~~~~~~~~~~~~~^~~~~~~~~~~~~
  make: *** [Makefile:61: src/delly] Error 1
  builder for '/nix/store/z49xhzrsfkppcwq7g7a391ks35k76pzv-delly-0.8.1.drv' failed with exit code 2
error: build of '/nix/store/l833ybxx2vy3yms3zkvrac2srdii8w90-samtools-1.9.drv' failed: builder for '/nix/store/l833ybxx2vy3yms3zkvrac2srdii8w90-samtools-1.9.drv' failed with exit code 2
builder for '/nix/store/l833ybxx2vy3yms3zkvrac2srdii8w90-samtools-1.9.drv' failed with exit code 1; last 10 log lines:
  
  Number of tests:
      total            .. 535
      passed           .. 502
      failed           .. 23
      expected failure .. 10
      unexpected pass  .. 0
  
  make: *** [Makefile:220: check] Error 1
  builder for '/nix/store/l833ybxx2vy3yms3zkvrac2srdii8w90-samtools-1.9.drv' failed with exit code 2
cannot build derivation '/nix/store/zfv7d9f9l71k0vryyxa6xkn4q49zmmv8-python2.7-pysam-0.15.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/inz5bl7i46n0dd3xdnn691yaqif1lx7f-python3.7-pysam-0.15.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8im929v6j1337yyx52zamv3nfsaz8zgd-python3.8-pysam-0.15.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0yx9hi5apncpcfaab9gn9nw9m40jjw4f-deepTools-3.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8kclvl98qksqbp9ggi054hnif707x9vi-python2.7-CNVkit-0.9.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g3ikq8ih98xjxn5kl055cfa25gw9ma79-python2.7-HTSeq-0.11.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9q7k0yfldwirk7kh3h9vb7b2g8djdl41-python3.7-CNVkit-0.9.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q365qwac1kf1x76qsqg74kr0jyiv3gs6-python3.7-HTSeq-0.11.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/va0i9xf8cwfrg0xzziqahag7a1ckcrhz-python3.8-CNVkit-0.9.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9wl1b27pahk0lj6ykd39yhp9wjbncxwd-python3.8-HTSeq-0.11.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f2dga7gfsqqp8hnin8742xk9zmw7g1zn-tebreak-1.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/p0jhcyd15ch4iwc5jch9vz3p229f9yam-truvari-1.3.2.drv': 1 dependencies couldn't be built
[1/6/8 built (4 failed), 250 copied (1227.2 MiB), 307.0 MiB DL] building octopus-0.6.3-beta oncannot build derivation '/nix/store/h1p15rgll27ka490261752d4anx88asb-env.drv': 14 dependencies couldn't be built
[7 built (4 failed), 251 copied (1237.9 MiB), 307.0 MiB DL]
error: build of '/nix/store/h1p15rgll27ka490261752d4anx88asb-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77104
14 package failed to build:
deeptools delly python27Packages.HTSeq python27Packages.cnvkit python27Packages.pysam python37Packages.HTSeq python37Packages.cnvkit python37Packages.pysam python38Packages.HTSeq python38Packages.cnvkit python38Packages.pysam samtools tebreak truvari

5 package built:
bcftools htslib mosdepth octopus-caller platypus
```
Failures likely unrelated, they are similar to those at https://github.com/NixOS/nixpkgs/pull/77134#issuecomment-573380083
