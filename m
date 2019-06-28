From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix the compilation of .proto on Darwin
Date: Fri, 28 Jun 2019 03:17:55 +0000
Message-ID: <63879.c506584735@nixpkgs.nixlore.dev>
In-Reply-To: <63879@nixpkgs.nixlore.dev>
References: <63879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63879#issuecomment-506584735
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a change enabling `--verbose_failures`. Now, we can see the same error I see on the other project.

@GrahamcOfBorg build bazel.tests

```
  (cd /private/var/tmp/_bazel_yl/e20faadaf9a0f54dcd282d21d9753065/sandbox/processwrapper-sandbox/3/execroot/our_workspace && \
  exec env - \
    PATH=/nix/store/2p5k5g7byv3vnswwlj5gramgrh31zdgm-clang-wrapper-7.1.0/bin:/nix/store/28g4y6vvypdqgfij86r8vzff3j6bb1w5-clang-7.1.0/bin:/nix/store/5ibk8xxh2ly7gypv14dyjrb4c5ly5306-coreutils-8.31/bin:/nix/store/1l2xnahjr23k1zgwfiv89c6w88jddvlz-cctools-binutils-darwin-wrapper/bin:/nix/store/b3yssmqyfc8yid9vyfq41g0m0gf38dj1-cctools-binutils-darwin/bin:/nix/store/5ibk8xxh2ly7gypv14dyjrb4c5ly5306-coreutils-8.31/bin:/nix/store/6lx2gmb5hk4bnyxrm7ldda6yg7rrpbgy-python3-3.7.3/bin:/nix/store/5ibk8xxh2ly7gypv14dyjrb4c5ly5306-coreutils-8.31/bin:/nix/store/5j429ifcj56whma1h565f9f8iw7iv6dj-findutils-4.6.0/bin:/nix/store/9rls681q6pzzrjrizpiigm29d87sgril-diffutils-3.7/bin:/nix/store/fah3qi1j15and1rdi3b9s42qfimvnq2i-gnused-4.7/bin:/nix/store/i7hnsnag89v55c9f6gzsmjm7hs3c5ygy-gnugrep-3.3/bin:/nix/store/xl08nd4gshlwxkrjz3h0sgyknznqhk4g-gawk-4.2.1/bin:/nix/store/7s4rfk8m58ic458was3ma2m3ricrsn5y-gnutar-1.32/bin:/nix/store/dchmhy3mlc3ivjnmhiq1x0a4b57y7mba-gzip-1.10/bin:/nix/store/8g5abpbdn1pa2cd359fydm87hi792z4j-bzip2-1.0.6.0.1-bin/bin:/nix/store/kpx5d5nwbccqr6jsnq2g6ladv8aknqcm-gnumake-4.2.1/bin:/nix/store/mlsjkws5zc9dja87npqy8g1vrfx1rf23-bash-4.4-p23/bin:/nix/store/zyv7avf4zcidnmds1j4b6qyv83hzr25w-patch-2.7.6/bin:/nix/store/lkjx3bfy5fimyxgzazzqna1dq6n1q6kh-xz-5.2.4-bin/bin:/nix/store/mlsjkws5zc9dja87npqy8g1vrfx1rf23-bash-4.4-p23/bin:/nix/store/5ibk8xxh2ly7gypv14dyjrb4c5ly5306-coreutils-8.31/bin:/nix/store/5j429ifcj56whma1h565f9f8iw7iv6dj-findutils-4.6.0/bin:/nix/store/xl08nd4gshlwxkrjz3h0sgyknznqhk4g-gawk-4.2.1/bin:/nix/store/i7hnsnag89v55c9f6gzsmjm7hs3c5ygy-gnugrep-3.3/bin:/nix/store/j1c5z9bf19943m7dwp6d94hgsf847y3d-gnutar-1.32/bin:/nix/store/fah3qi1j15and1rdi3b9s42qfimvnq2i-gnused-4.7/bin:/nix/store/dchmhy3mlc3ivjnmhiq1x0a4b57y7mba-gzip-1.10/bin:/nix/store/3dzl9y7ii4ba8vjfz3h5wh8m1kgci0nh-which-2.21/bin:/nix/store/xx360szy4vblxn8zw1cfrgivg38xqalz-unzip-6.0/bin \
    PWD=/proc/self/cwd \
  external/local_config_cc/cc_wrapper.sh -o bazel-out/host/bin/external/com_google_protobuf/protoc bazel-out/host/bin/external/com_google_protobuf/_objs/protoc/main.o bazel-out/host/bin/external/com_google_protobuf/libprotoc_lib.a bazel-out/host/bin/external/com_google_protobuf/libprotobuf.a bazel-out/host/bin/external/com_google_protobuf/libprotobuf_lite.a bazel-out/host/bin/external/net_zlib/libzlib.a -lpthread -lm -lpthread -lm -lpthread -lm -lpthread -lm -Wl,-S -undefined dynamic_lookup -headerpad_max_install_names -lstdc++ -lm '')
Execution platform: @bazel_tools//platforms:host_platform

Use --sandbox_debug to see verbose messages from the sandbox
/nix/store/3307a5slhaq4jnpibhkih5k681wksbhy-bash/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.ISO-8859-1): No such file or directory
/nix/store/mlsjkws5zc9dja87npqy8g1vrfx1rf23-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.ISO-8859-1): No such file or directory
gcc: error: : No such file or directory
```
