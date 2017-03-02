From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm-quote-tools: 1.0.2 -> 1.0.3
Date: Thu, 02 Mar 2017 12:01:46 +0000
Message-ID: <23351.c283635463@nixpkgs.nixlore.dev>
In-Reply-To: <23351@nixpkgs.nixlore.dev>
References: <23351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23351#issuecomment-283635463
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens openssl is probably loaded via `dlopen`. In this case LD_LIBRARY_PATH needs to be extended to include openssl. *UPDATE* it is dynamically linked:

```
$ ldd ./tpm_mkaik
        linux-vdso.so.1 (0x00007ffc1e0d7000)
        libtspi.so.1 => /nix/store/vyg7f3fa4lb73c4nwjzkjqninvh6cv5d-trousers-0.3.13/lib/libtspi.so.1 (0x00007fe698601000)
        libc.so.6 => /nix/store/a5gvhlwrday3dj8z3v09nr65ngn5jzq3-glibc-2.25/lib/libc.so.6 (0x00007fe698262000)
        libcrypto.so.1.0.0 => not found
        libpthread.so.0 => /nix/store/a5gvhlwrday3dj8z3v09nr65ngn5jzq3-glibc-2.25/lib/libpthread.so.0 (0x00007fe698044000)
        libcrypto.so.1.0.0 => /nix/store/b9nf47v92wm21vjr1yids22wqgwykxbw-openssl-1.0.2k/lib/libcrypto.so.1.0.0 (0x00007fe697c08000)
        libssl.so.1.0.0 => /nix/store/b9nf47v92wm21vjr1yids22wqgwykxbw-openssl-1.0.2k/lib/libssl.so.1.0.0 (0x00007fe69799a000)
        libgcc_s.so.1 => /nix/store/a5gvhlwrday3dj8z3v09nr65ngn5jzq3-glibc-2.25/lib/libgcc_s.so.1 (0x00007fe697784000)
        /nix/store/a5gvhlwrday3dj8z3v09nr65ngn5jzq3-glibc-2.25/lib/ld-linux-x86-64.so.2 (0x00007fe69886f000)
        libdl.so.2 => /nix/store/a5gvhlwrday3dj8z3v09nr65ngn5jzq3-glibc-2.25/lib/libdl.so.2 (0x00007fe697580000
```
