From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Tue, 24 Oct 2017 13:21:20 +0000
Message-ID: <28376.c338987680@nixpkgs.nixlore.dev>
In-Reply-To: <28376@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#issuecomment-338987680
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and no, I guess? 😼 
It is just a build-time dependency in the `curl` derivation but :

```bash
[demo@nixos:~]$ nixos-version 
17.09.1812.36a4dc392a (Hummingbird)

[demo@nixos:~]$ find /nix/store/ -name "nghttpx"

[demo@nixos:~]$ nix-env -iA nixos.curlFull
installing ‘curl-7.56.0’
these paths will be fetched (2.80 MiB download, 5.24 MiB unpacked):
  /nix/store/3lg7jw4g54cy7l65bjk5qzwlb5m7cdxy-c-ares-1.13.0
  /nix/store/4z1n838nkpy42ns4ks749cjldgs5z4l2-openldap-2.4.45-dev
  /nix/store/a3ls83adr1dndnqm1r8d1rj50kq5rhl0-libev-4.24
  /nix/store/chkpwifxfmbkm4sdky2kdlhi2wb7ndld-libssh2-1.8.0-dev
>>/nix/store/dq226ai0lcr5kcp7d978q3ma71l6972i-nghttp2-1.20.0
  /nix/store/hsj75yi8k7m427xdg9xbb98qwc8xr92r-curl-7.56.0-devdoc
  /nix/store/jfd7rlwrkahyql7caknnnxpr1mcrfx3s-curl-7.56.0-dev
  /nix/store/kfiy6my66r0vl1kklwnb0q1x93mn04xq-nghttp2-1.20.0-dev
  /nix/store/lmm7dxr0dip3c545xn4gadb9h4jvij0m-curl-7.56.0-man
  /nix/store/pdlgahwrfx627ksx370difq2144y2wnz-curl-7.56.0-debug
  /nix/store/phhy9mspjwgzm4nv0c5c1j0vkpp9zapn-libidn-1.33-bin
  /nix/store/x03p60i19375ir9hsk6ac0wk1jiza30p-libidn-1.33-dev
[...]

[demo@nixos:~]$ tree /nix/store/dq226ai0lcr5kcp7d978q3ma71l6972i-nghttp2-1.20.0
/nix/store/dq226ai0lcr5kcp7d978q3ma71l6972i-nghttp2-1.20.0
├── bin
│   ├── h2load
│   ├── nghttp
│   ├── nghttpd
│   └── nghttpx
└── share
    ├── doc
    │   └── nghttp2
    │       └── README.rst
    ├── man
    │   └── man1
    │       ├── h2load.1.gz
    │       ├── nghttp.1.gz
    │       ├── nghttpd.1.gz
    │       └── nghttpx.1.gz
    └── nghttp2
        └── fetch-ocsp-response

7 directories, 10 files

[demo@nixos:~]$ find /nix/store/ -name "nghttpx"
/nix/store/dq226ai0lcr5kcp7d978q3ma71l6972i-nghttp2-1.20.0/bin/nghttpx
```
