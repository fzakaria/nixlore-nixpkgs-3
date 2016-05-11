From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wine-unstable: 1.9.7 -> 1.9.11; add optional dependencies; opencl-icd: init; refactor flags
Date: Wed, 11 May 2016 16:50:51 +0000
Message-ID: <15367.c218519997@nixpkgs.nixlore.dev>
In-Reply-To: <15367@nixpkgs.nixlore.dev>
References: <15367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15367#issuecomment-218519997
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another patch, to encode the (already depended on) libtxc_dxtn library into RPATH.
Regarding closure size:

```
> du -sh --total $(nix-store -qR /nix/store/8mynl7igi0s3zvg73b5d4hkfj4wkjzqw-wine-wow-1.9.8-staging)
...
1.5G    total
```

vs

```
> du -sh --total $(nix-store -qR /nix/store/0f88afn3fn4zxwwpsg7vzb0j3dyvqql9-wine-wow-1.9.9-staging)
...
1.8G    total
```

If you feel that's too much, I can hide it behind flags
