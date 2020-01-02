From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: fix static musl build
Date: Thu, 02 Jan 2020 22:53:04 +0000
Message-ID: <76833.r337895995@nixpkgs.nixlore.dev>
In-Reply-To: <76833@nixpkgs.nixlore.dev>
References: <76833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76833#pullrequestreview-337895995
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-76833/nixpkgs]$ ls -1 $(nix-build . -A gflags)/lib
cmake
libgflags.a
libgflags_nothreads.a
libgflags_nothreads.so
libgflags_nothreads.so.2.2
libgflags_nothreads.so.2.2.2
libgflags.so
libgflags.so.2.2
libgflags.so.2.2.2
pkgconfig

[nix-shell:~/.cache/nixpkgs-review/pr-76833/nixpkgs]$ ls -1 $(nix-build . -A pkgsStatic.gflags)/lib
cmake
libgflags.a
libgflags_nothreads.a
pkgconfig
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
