From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include pkgconfig files
Date: Sun, 13 Oct 2019 13:37:46 +0000
Message-ID: <68927.c541419271@nixpkgs.nixlore.dev>
In-Reply-To: <68927@nixpkgs.nixlore.dev>
References: <68927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68927#issuecomment-541419271
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am having trouble getting the source from intel: `error: cannot download l_mkl_2019.3.199.tgz from any mirror`. Is this still the latest version?
```
nix-prefetch-url $(nix eval --raw "(with import <nixpkgs> {}; builtins.head mkl.src.urls)")
```
works on my end.
