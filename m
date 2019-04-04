From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure-size: Cross compiled simple C++ application depends on gcc & host libs
Date: Thu, 04 Apr 2019 18:31:13 +0000
Message-ID: <58981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58981
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is possibly an instance of this issue: #53424
With glibc `dontStrip = true` commented out as described in #35251, The dependencies of a simple C program, when cross compiled, are fairly minimal (Throughout this issue report, host architecture is aarch64, so armv7l target is cross compiled):
```
% nix-store -q --tree $(nix eval nixpkgs.pkgsCross.armv7l-hf-multiplatform.hello.outPath | tr -d '"') 
/nix/store/76inxagd7vkgz947nc5arf7vghsad03a-hello-2.10-armv7l-unknown-linux-gnueabihf
+---/nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf
|   +---/nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
+---/nix/store/76inxagd7vkgz947nc5arf7vghsad03a-hello-2.10-armv7l-unknown-linux-gnueabihf [...]
```
However, if you cross compile a very simple C++ application (I created a trivial C++ hello world package, hello-cpp), it has a massive closure:
```
% nix-store -q --tree $(nix eval nixpkgs.pkgsCross.armv7l-hf-multiplatform.hello-cpp.outPath | tr -d '"')
/nix/store/m20s5wffs450mgw8q135976anlxhcwc3-hello-cpp-2-armv7l-unknown-linux-gnueabihf
+---/nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf
|   +---/nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
+---/nix/store/8kv91ppvnwj8hi0l6d4ra4gjc5x03h9b-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0
    +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27
    |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    +---/nix/store/2g7qg3dmmv863jjmbqb1gj5nnpr165f7-gcc-7.4.0-lib
    |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   +---/nix/store/2g7qg3dmmv863jjmbqb1gj5nnpr165f7-gcc-7.4.0-lib [...]
    +---/nix/store/q9ni562liz1zm9f88jg5vjabqx23xbcm-gmp-6.1.2
    |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   +---/nix/store/2g7qg3dmmv863jjmbqb1gj5nnpr165f7-gcc-7.4.0-lib [...]
    |   +---/nix/store/q9ni562liz1zm9f88jg5vjabqx23xbcm-gmp-6.1.2 [...]
    +---/nix/store/6gj04mgnm65xmmpszk7z0lwdldn1xvas-isl-0.17.1
    |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   +---/nix/store/q9ni562liz1zm9f88jg5vjabqx23xbcm-gmp-6.1.2 [...]
    |   +---/nix/store/6gj04mgnm65xmmpszk7z0lwdldn1xvas-isl-0.17.1 [...]
    +---/nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
    +---/nix/store/dsrq1pnw5rds171r372m648rcm24nmbw-mpfr-4.0.2
    |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   +---/nix/store/q9ni562liz1zm9f88jg5vjabqx23xbcm-gmp-6.1.2 [...]
    |   +---/nix/store/dsrq1pnw5rds171r372m648rcm24nmbw-mpfr-4.0.2 [...]
    +---/nix/store/dpdd5nbxbbgz150d0w1fpy12msxxw281-libmpc-1.1.0
    |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   +---/nix/store/q9ni562liz1zm9f88jg5vjabqx23xbcm-gmp-6.1.2 [...]
    |   +---/nix/store/dsrq1pnw5rds171r372m648rcm24nmbw-mpfr-4.0.2 [...]
    |   +---/nix/store/dpdd5nbxbbgz150d0w1fpy12msxxw281-libmpc-1.1.0 [...]
    +---/nix/store/i5g3si45gdydzw1d0pc28sq4l0y84ksd-zlib-1.2.11
    |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    +---/nix/store/j2aqqxr88lqzmhy0k0qi1q70vk5ds0xi-linux-headers-4.19.16
    +---/nix/store/sln9iyq2pqmim16pxyigjj5jqlfqi8fb-glibc-2.27-armv7l-unknown-linux-gnueabihf-dev
    |   +---/nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
    |   +---/nix/store/j2aqqxr88lqzmhy0k0qi1q70vk5ds0xi-linux-headers-4.19.16 [...]
    |   +---/nix/store/ywxknjr31nap2lmbyj7l5y8b1cgzv8jh-glibc-2.27-armv7l-unknown-linux-gnueabihf-bin
    |       +---/nix/store/0s6yah4v71z5jqvsp1l8zvssjv1xka1l-bash-4.4-p23
    |       |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |       |   +---/nix/store/0s6yah4v71z5jqvsp1l8zvssjv1xka1l-bash-4.4-p23 [...]
    |       +---/nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
    +---/nix/store/yjdmhmgapqz2jhx0b6paavv40rk70gvl-armv7l-unknown-linux-gnueabihf-binutils-wrapper-2.31.1
    |   +---/nix/store/0s6yah4v71z5jqvsp1l8zvssjv1xka1l-bash-4.4-p23 [...]
    |   +---/nix/store/3acia3jhcddv25hak7z73yh6adnyl0vz-expand-response-params
    |   |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   +---/nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
    |   +---/nix/store/cib5daqwbsbk6009r7pcpkd0snsf8brx-coreutils-8.30
    |   |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   |   +---/nix/store/2ddlh6qy4qgzcdlh3lj44ynrbivr59fj-attr-2.4.48
    |   |   |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   |   |   +---/nix/store/2ddlh6qy4qgzcdlh3lj44ynrbivr59fj-attr-2.4.48 [...]
    |   |   +---/nix/store/lf7vr1lrzs8nnclhl85gl502sa17cb0b-acl-2.2.53
    |   |   |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   |   |   +---/nix/store/2ddlh6qy4qgzcdlh3lj44ynrbivr59fj-attr-2.4.48 [...]
    |   |   |   +---/nix/store/lf7vr1lrzs8nnclhl85gl502sa17cb0b-acl-2.2.53 [...]
    |   |   +---/nix/store/cib5daqwbsbk6009r7pcpkd0snsf8brx-coreutils-8.30 [...]
    |   +---/nix/store/hlxjrcf60czf8h7a43x0ryy5wj912i89-armv7l-unknown-linux-gnueabihf-binutils-2.31.1
    |   |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   |   +---/nix/store/i5g3si45gdydzw1d0pc28sq4l0y84ksd-zlib-1.2.11 [...]
    |   |   +---/nix/store/84q5kyffv30hbw80ywh05m4b18s0vhza-zlib-1.2.11-dev
    |   |   |   +---/nix/store/i5g3si45gdydzw1d0pc28sq4l0y84ksd-zlib-1.2.11 [...]
    |   |   |   +---/nix/store/84q5kyffv30hbw80ywh05m4b18s0vhza-zlib-1.2.11-dev [...]
    |   |   +---/nix/store/9lqrs6ii8nzq58j62slwgmp6mmg9kyff-glibc-2.27-dev
    |   |   |   +---/nix/store/6dc1i53b00gqdp6mvav4f574admb38fl-linux-headers-4.19.16
    |   |   |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   |   |   +---/nix/store/9320a08ll4vw3226xb9bkjg4rd202n0c-glibc-2.27-bin
    |   |   |       +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   |   |       +---/nix/store/9320a08ll4vw3226xb9bkjg4rd202n0c-glibc-2.27-bin [...]
    |   |   +---/nix/store/93c3l5pdxnmnrq8ryh0jaln7npp343ip-gcc-7.4.0
    |   |   |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   |   |   +---/nix/store/2g7qg3dmmv863jjmbqb1gj5nnpr165f7-gcc-7.4.0-lib [...]
    |   |   |   +---/nix/store/9lqrs6ii8nzq58j62slwgmp6mmg9kyff-glibc-2.27-dev [...]
    |   |   |   +---/nix/store/i5g3si45gdydzw1d0pc28sq4l0y84ksd-zlib-1.2.11 [...]
    |   |   |   +---/nix/store/93c3l5pdxnmnrq8ryh0jaln7npp343ip-gcc-7.4.0 [...]
    |   |   +---/nix/store/hlxjrcf60czf8h7a43x0ryy5wj912i89-armv7l-unknown-linux-gnueabihf-binutils-2.31.1 [...]
    |   +---/nix/store/ywxknjr31nap2lmbyj7l5y8b1cgzv8jh-glibc-2.27-armv7l-unknown-linux-gnueabihf-bin [...]
    |   +---/nix/store/sln9iyq2pqmim16pxyigjj5jqlfqi8fb-glibc-2.27-armv7l-unknown-linux-gnueabihf-dev [...]
    |   +---/nix/store/yjdmhmgapqz2jhx0b6paavv40rk70gvl-armv7l-unknown-linux-gnueabihf-binutils-wrapper-2.31.1 [...]
    +---/nix/store/z63cy9y7d2gha1rw7d7aswzrfp4f98ia-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0-lib
    |   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    |   +---/nix/store/2g7qg3dmmv863jjmbqb1gj5nnpr165f7-gcc-7.4.0-lib [...]
    |   +---/nix/store/z63cy9y7d2gha1rw7d7aswzrfp4f98ia-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0-lib [...]
    +---/nix/store/8kv91ppvnwj8hi0l6d4ra4gjc5x03h9b-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0 [...]
```
We can see that the actual dependencies of the hello-cpp binary are quite reasonable: It needs the linker, libc, libm from the cross-glibc package, but also needs libstdc++ and libgcc_s. 
```
% /nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf/lib/ld-linux-armhf.so.3 --list /nix/store/m20s5wffs450mgw8q135976anlxhcwc3-hello-cpp-2-armv7l-unknown-linux-gnueabihf/bin/hello-cpp 
        libstdc++.so.6 => /nix/store/8kv91ppvnwj8hi0l6d4ra4gjc5x03h9b-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0/armv7l-unknown-linux-gnueabihf/lib/libstdc++.so.6 (0xf6fa2000)
        libm.so.6 => /nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf/lib/libm.so.6 (0xf6f1c000)
        libgcc_s.so.1 => /nix/store/8kv91ppvnwj8hi0l6d4ra4gjc5x03h9b-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0/armv7l-unknown-linux-gnueabihf/lib/libgcc_s.so.1 (0xf6eed000)
        libc.so.6 => /nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf/lib/libc.so.6 (0xf6dac000)
        /nix/store/8yanx7clq5050zf3ikyjrbivshzhvhp1-glibc-2.27-armv7l-unknown-linux-gnueabihf/lib/ld-linux-armhf.so.3 (0xaae1e000)
```
However, it appears, libstdc++ and libgcc are bundled up with lots of other libs and binaries in the *-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0 output. Since these binaries include the cross compiler, they depend on various host packages such as glibc.

I notice that if I compile hello-cpp for the native platform, it instead depends on gcc-7.4.0-libs, which includes only the libraries. Is there a reason the cross-toolchain C++ libraries aren't split into their own output?
```
% nix-store -q --tree $(nix eval nixpkgs.hello-cpp.outPath | tr -d '"')      
/nix/store/x4jwbn4zbhd9gvsfaxlzfp44mcc64jva-hello-cpp-2
+---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27
|   +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
+---/nix/store/2g7qg3dmmv863jjmbqb1gj5nnpr165f7-gcc-7.4.0-lib
    +---/nix/store/m6bmjrz6zqp95qaj2jimyqyq65azis8v-glibc-2.27 [...]
    +---/nix/store/2g7qg3dmmv863jjmbqb1gj5nnpr165f7-gcc-7.4.0-lib [...]
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"aarch64-linux"`
 - host os: `Linux 3.10.104, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/home/thrall/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58981
