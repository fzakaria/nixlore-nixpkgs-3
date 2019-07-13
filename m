From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.27.0 -> 0.28.0
Date: Sat, 13 Jul 2019 16:21:36 +0000
Message-ID: <64633.c511134810@nixpkgs.nixlore.dev>
In-Reply-To: <64633@nixpkgs.nixlore.dev>
References: <64633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64633#issuecomment-511134810
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guibou looks like the update broke the protocol buffer test on Darwin.

```
ERROR: /private/var/tmp/_bazel_nixbld1/56203a21b662facfb0adf82c2b07e3a9/external/net_zlib/BUILD.bazel:32:1: C++ compilation of rule '@net_zlib//:zlib' failed (Exit 1) cc_wrapper.sh failed: error executing command
  (cd /private/var/tmp/_bazel_nixbld1/56203a21b662facfb0adf82c2b07e3a9/sandbox/processwrapper-sandbox/6/execroot/our_workspace && \
  exec env - \
    PATH=/nix/store/p9xdhw6viqrypbr09l7ng7g5065kpdm1-clang-wrapper-7.1.0/bin:/nix/store/fij6h4964v39gm5aq8mvbhdr10j0p21k-clang-7.1.0/bin:/nix/store/5cdflskg7jx9cpff4vsyf5sxbrjjllfb-coreutils-8.31/bin:/nix/store/m8vcwp3hjv85922smxskg34c529h2ida-cctools-binutils-darwin-wrapper/bin:/nix/store/waf53jjjraax73qh2dd4gv2kyjlrr8c5-cctools-binutils-darwin/bin:/nix/store/5cdflskg7jx9cpff4vsyf5sxbrjjllfb-coreutils-8.31/bin:/nix/store/q184fsdwhnmx9mms03xmkbr0z1p3a0gf-python3-3.7.3/bin:/nix/store/fjqppjgwjhck86i1mbi0xcl9sqfak3j4-zulu1.8.0_121-8.20.0.5/bin:/nix/store/5cdflskg7jx9cpff4vsyf5sxbrjjllfb-coreutils-8.31/bin:/nix/store/gdir7ra6gy3j8sxhldl4xaxmbz1xywl4-findutils-4.6.0/bin:/nix/store/fiwnv6ijgjjpywdx9ckqndrmg7zlznd3-diffutils-3.7/bin:/nix/store/rfyb5gz7vai05fkp6ldv2lfsp3kkvip8-gnused-4.7/bin:/nix/store/sbvlq46p8nvv6w32wlxqmglpqyv8d9c8-gnugrep-3.3/bin:/nix/store/pha9hn37idbvyi40lyl7ibdyzpi0ddii-gawk-4.2.1/bin:/nix/store/cp0b7sm29p8cmfzd41dpi5f5v19agaf8-gnutar-1.32/bin:/nix/store/j4sdv6jcnr5q5c3w49y1h62v0sslam9v-gzip-1.10/bin:/nix/store/wh2pnfvbbq96x3s6igplscyfx6hbkjzj-bzip2-1.0.6.0.1-bin/bin:/nix/store/bg2s6jcz0xlgdl636m2gcp90k8d93skl-gnumake-4.2.1/bin:/nix/store/b2av89f8yinc8vwcx83iryfmafvfmx01-bash-4.4-p23/bin:/nix/store/6aqhx0h6zijd06cwasb53g8d2pnchjc4-patch-2.7.6/bin:/nix/store/0v5wcl0cvpwbd6pmw642z5y6wk73ghfj-xz-5.2.4-bin/bin:/nix/store/b2av89f8yinc8vwcx83iryfmafvfmx01-bash-4.4-p23/bin:/nix/store/5cdflskg7jx9cpff4vsyf5sxbrjjllfb-coreutils-8.31/bin:/nix/store/gdir7ra6gy3j8sxhldl4xaxmbz1xywl4-findutils-4.6.0/bin:/nix/store/pha9hn37idbvyi40lyl7ibdyzpi0ddii-gawk-4.2.1/bin:/nix/store/sbvlq46p8nvv6w32wlxqmglpqyv8d9c8-gnugrep-3.3/bin:/nix/store/jsyr7jbc3iwms8l8ry9cyp9mgj5dx99z-gnutar-1.32/bin:/nix/store/rfyb5gz7vai05fkp6ldv2lfsp3kkvip8-gnused-4.7/bin:/nix/store/j4sdv6jcnr5q5c3w49y1h62v0sslam9v-gzip-1.10/bin:/nix/store/57wmc7hf2fwdl0nvhhwk0kbk0smv1qb9-which-2.21/bin:/nix/store/m4lwqhgrpcrxxsy8dsm78588k5qggwaf-unzip-6.0/bin \
    PWD=/proc/self/cwd \
  external/local_config_cc/cc_wrapper.sh -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -g0 -O2 '-D_FORTIFY_SOURCE=1' -DNDEBUG -ffunction-sections -fdata-sections -MD -MF bazel-out/host/bin/external/net_zlib/_objs/zlib/gzclose.d '-frandom-seed=bazel-out/host/bin/external/net_zlib/_objs/zlib/gzclose.o' -iquote external/net_zlib -iquote bazel-out/host/bin/external/net_zlib -isystem external/net_zlib/zlib/include -isystem bazel-out/host/bin/external/net_zlib/zlib/include -g0 -Wno-unused-variable -Wno-implicit-function-declaration -fno-canonical-system-headers -Wno-builtin-macro-redefined '-D__DATE__="redacted"' '-D__TIMESTAMP__="redacted"' '-D__TIME__="redacted"' -c external/net_zlib/gzclose.c -o bazel-out/host/bin/external/net_zlib/_objs/zlib/gzclose.o)
Execution platform: @bazel_tools//platforms:host_platform
Use --sandbox_debug to see verbose messages from the sandbox
src/main/tools/process-wrapper-legacy.cc:58: "execvp(external/local_config_cc/cc_wrapper.sh, ...)": No such file or directory
INFO: Elapsed time: 11.935s, Critical Path: 0.33s
INFO: 2 processes: 2 processwrapper-sandbox.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
builder for '/nix/store/3r69nndgnk9bc0dsjnk15910i7c3rlmc-bazel-test-protocol-buffers.drv' failed with exit code 1
error: build of '/nix/store/3r69nndgnk9bc0dsjnk15910i7c3rlmc-bazel-test-protocol-buffers.drv' failed
```
