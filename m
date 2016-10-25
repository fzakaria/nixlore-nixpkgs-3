From: "2chilled" <2chilled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload: init at stable
Date: Tue, 25 Oct 2016 15:49:21 +0000
Message-ID: <19833.rc84935430@nixpkgs.nixlore.dev>
In-Reply-To: <19833.rc84759681@nixpkgs.nixlore.dev>
References: <19833@nixpkgs.nixlore.dev> <19833.rc84759681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19833#discussion_r84935430
X-GitHub-Login: 2chilled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19260,11 +19260,16 @@ in modules // {
> [...]
> +    propagatedBuildInputs = with self; [ pkgs.curl pkgs.openssl.out ];
>  
>      # error: invalid command 'test'
>      doCheck = false;
>  
> +    #TODO no idea why this is needed
> +    postInstall = ''
> +      ln -s ${pkgs.openssl.out}/lib/libcrypto* $out/lib/

```
ldd result/lib/python2.7/site-packages/pycurl.so 
        linux-vdso.so.1 (0x00007ffe4ff9a000)
        libgcc_s.so.1 => /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libgcc_s.so.1 (0x00007f492376d000)
        libcurl.so.4 => /nix/store/wl6zyv8102v5c0wafxyp665y1xqca6ay-curl-7.50.3/lib/libcurl.so.4 (0x00007f49234f9000)
        libpython2.7.so.1.0 => /nix/store/18ns8aqaglqh7k0fn2cqih8kc29qsryg-python-2.7.12/lib/libpython2.7.so.1.0 (0x00007f492311b000)
        libpthread.so.0 => /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libpthread.so.0 (0x00007f4922efe000)
        libc.so.6 => /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libc.so.6 (0x00007f4922b5e000)
        libcrypto.so.1.0.0 => not found
        libnghttp2.so.14 => /nix/store/49pvdx6m91inzr0afrd89n9p6i1r2xz3-nghttp2-1.14.1-lib/lib/libnghttp2.so.14 (0x00007f4922939000)
        libssh2.so.1 => /nix/store/507j9c95hhyg2pm1arpjimyfcf6q022n-libssh2-1.7.0/lib/libssh2.so.1 (0x00007f492270b000)
        libssl.so.1.0.0 => /nix/store/4vq58j5cdpwpxmw2272kp3g9l9g8h71v-openssl-1.0.2j/lib/libssl.so.1.0.0 (0x00007f492249d000)
        libcrypto.so.1.0.0 => /nix/store/4vq58j5cdpwpxmw2272kp3g9l9g8h71v-openssl-1.0.2j/lib/libcrypto.so.1.0.0 (0x00007f492205f000)
        libz.so.1 => /nix/store/caz03y58cyrqn4i5ckdw4i21g9sdjb18-zlib-1.2.8/lib/libz.so.1 (0x00007f4921e49000)
        libdl.so.2 => /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libdl.so.2 (0x00007f4921c45000)
        libutil.so.1 => /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libutil.so.1 (0x00007f4921a42000)
        libm.so.6 => /nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/libm.so.6 (0x00007f492173d000)
        /nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24/lib64/ld-linux-x86-64.so.2 (0x00005595a1f4b000)
```
