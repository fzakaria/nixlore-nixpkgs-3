From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Tue, 17 Oct 2017 15:20:29 +0000
Message-ID: <30434.c337267512@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-337267512
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I managed to enable the sandbox and I'm getting yet another error:

```
🍃  Building Bazel with Bazel.
.WARNING: /tmp/bazel_GwJ9FX3o/out/external/bazel_tools/WORKSPACE:1: Workspace name in /tmp/bazel_GwJ9FX3o/out/external/bazel_tools/WORKSPACE (@io_bazel) does not match the name given in the repository's definition (@bazel_tools); this will cause a build error in future versions.
INFO: Found 1 target...
ERROR: /tmp/nix-build-bazel-0.4.5.drv-0/third_party/zlib/BUILD:9:1: C++ compilation of rule '//third_party/zlib:zlib' failed: gcc failed: error executing command 
  (cd /tmp/bazel_GwJ9FX3o/out/execroot/nix-build-bazel-0.4.5.drv-0 && \
  exec env - \
    PATH=/nix/store/qh1ikg5lsnhiglsrfjz9k69fhzq17v8h-gcc-wrapper-6.4.0/bin:/nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/bin:/nix/store/9i5bj3c48vrdb4m4khbhaipvhy3m0bh0-binutils-2.28.1/bin:/nix/store/x0l1173jd26pnagv1ydsqhj4alfd2l9z-glibc-2.25-49-bin/bin:/nix/store/8qh2yq93x7ijvkvrf9gi0jhxr8jwh341-coreutils-8.28/bin:/nix/store/ci380q0m2lwv2w98rgqdbqh08zyhbxly-openjdk-8u144b01/bin:/nix/store/mlhv28m1v1glgxf1i07yy2xmw70slcd8-openjdk-8u144b01-jre/bin:/nix/store/r7diwi12ld7n2v3z6ybvdnl74zh7bzfl-zip-3.0/bin:/nix/store/davzb06kryh486ynm7q7kwg387rvlx63-unzip-6.0/bin:/nix/store/pdhd6442zdmc6cwl43mvk5qjjwsvgd3d-which-2.21/bin:/nix/store/84x58f3nz0807v9fby44c8k5sz1hdvss-patchelf-0.9/bin:/nix/store/x3aabh4qy5kfmnkljcm0fmnjvk83mkf8-paxctl-0.9/bin:/nix/store/qh1ikg5lsnhiglsrfjz9k69fhzq17v8h-gcc-wrapper-6.4.0/bin:/nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/bin:/nix/store/9i5bj3c48vrdb4m4khbhaipvhy3m0bh0-binutils-2.28.1/bin:/nix/store/x0l1173jd26pnagv1ydsqhj4alfd2l9z-glibc-2.25-49-bin/bin:/nix/store/8qh2yq93x7ijvkvrf9gi0jhxr8jwh341-coreutils-8.28/bin:/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin:/nix/store/8qh2yq93x7ijvkvrf9gi0jhxr8jwh341-coreutils-8.28/bin:/nix/store/bbjlrsdwxx6syy6qyfhnzykrl2mx2sx2-findutils-4.6.0/bin:/nix/store/27zzah3yb7r2zsx3l1mjmsavfyri55zr-diffutils-3.6/bin:/nix/store/fnd9290qsby769l8zmh982yrcmxc5qj8-gnused-4.4/bin:/nix/store/sdz6f70558njbvv005a5acp8wz1jq7xi-gnugrep-3.1/bin:/nix/store/b41mihdw1a7zzal16kcdpabrbvqhf7xr-gawk-4.1.4/bin:/nix/store/q6nivamar2h6havsq73iyhcdnfd5jw7h-gnutar-1.29/bin:/nix/store/42y51bqv59l4x5dlr0j9c13n9vbsd7cd-gzip-1.8/bin:/nix/store/migmjb53v38qrjxa0bb6v3wmrwpv7d2y-bzip2-1.0.6.0.1-bin/bin:/nix/store/fp9z69i41s78k3m69p11aynm1hfxapna-gnumake-4.2.1/bin:/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin:/nix/store/99v6v4qvk2p4ynpqsy0yqzkrfjdqpj8g-patch-2.7.5/bin:/nix/store/bhw4c05qqvvw78rd89kl6j2hrab7icgl-xz-5.2.3-bin/bin \
    TMPDIR=/tmp \
  /nix/store/qh1ikg5lsnhiglsrfjz9k69fhzq17v8h-gcc-wrapper-6.4.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -B/nix/store/qh1ikg5lsnhiglsrfjz9k69fhzq17v8h-gcc-wrapper-6.4.0/bin -B/usr/bin -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -g0 -O2 '-D_FORTIFY_SOURCE=1' -DNDEBUG -ffunction-sections -fdata-sections -g0 -MD -MF bazel-out/host/bin/third_party/zlib/_objs/zlib/third_party/zlib/gzclose.d -iquote . -iquote bazel-out/host/genfiles -iquote external/bazel_tools -iquote bazel-out/host/genfiles/external/bazel_tools -isystem third_party/zlib -isystem bazel-out/host/genfiles/third_party/zlib -isystem external/bazel_tools/tools/cpp/gcc3 -w -fno-canonical-system-headers -Wno-builtin-macro-redefined '-D__DATE__="redacted"' '-D__TIMESTAMP__="redacted"' '-D__TIME__="redacted"' -c third_party/zlib/gzclose.c -o bazel-out/host/bin/third_party/zlib/_objs/zlib/third_party/zlib/gzclose.o): java.io.IOException: Cannot run program "/tmp/bazel_GwJ9FX3o/out/execroot/nix-build-bazel-0.4.5.drv-0/_bin/process-wrapper" (in directory "/tmp/bazel_GwJ9FX3o/out/execroot/nix-build-bazel-0.4.5.drv-0"): error=2, No such file or directory.
Target //src:bazel failed to build
INFO: Elapsed time: 13.925s, Critical Path: 0.46s

ERROR: Could not build Bazel
```
