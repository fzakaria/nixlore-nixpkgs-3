From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.123200.0405 -> 2.2.128100.0627
Date: Sat, 30 Jun 2018 12:46:39 +0000
Message-ID: <42742.c401539089@nixpkgs.nixlore.dev>
In-Reply-To: <42742@nixpkgs.nixlore.dev>
References: <42742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42742#issuecomment-401539089
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build this locally and try to start it, I get this error:
```
result/bin/zoom-us 
sh: /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6: version `GLIBC_2.27' not found (required by /nix/store/nlq683r0lsrqgkg0pnmcr5x2fi64b3yq-v4l-utils-1.14.2/lib/libv4l2.so.0)
zoom started.
Could not initialize GLX
Aborted
```
Might be some kind of version clash between the bundled libraries and the nixpkgs ones, or an impurity in the build.
