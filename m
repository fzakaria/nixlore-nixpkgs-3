From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: Init at 0.20200424
Date: Tue, 28 Apr 2020 20:54:46 +0000
Message-ID: <86174.rc416915849@nixpkgs.nixlore.dev>
In-Reply-To: <86174.rc416491040@nixpkgs.nixlore.dev>
References: <86174@nixpkgs.nixlore.dev> <86174.rc416491040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86174#discussion_r416915849
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "git://git.kernel.org/pub/scm/linux/kernel/git/will/${pname}.git";
> +    rev = "c0c45eed4f3fb799764979dec5cfb399071d6916";
> +    sha256 = "0ir6aqvipss145r85324nw84k4ilzxa2rsa1wr5303p1h6gs0qkk";
> +  };
> +
> +  makeFlags = [ "DESTDIR=$(out)" "prefix=/" ];

It doesn't try to install outside of prefix.  It oddly uses `$HOME` as its default `prefix`, which causes a `homeless-shelter` path component in the installed path.  Default `DESTDIR` is empty.

Oh, I see that I don't need both DESTDIR and prefix -- just `prefix=$(out)` also works.

| makeFlags       | Outcome |
| ---- | ---- |
| (nothing)          | `cannot create directory '/homeless-shelter': Permission denied` |
| `DESTDIR=$(out)` | Executable is `result/homeless-shelter/bin/lkvm` (bad) |
| `DESTDIR=$(out) prefix=/` | Executable is `result/bin/lkvm` (good) |
| `DESTDIR=$(out) prefix=` | Executable is `result/bin/lkvm` (good) |
|  `prefix=$(out)` | Executable is `result/bin/lkvm` (good) |

All three of the entries labelled "(good)" produce the same binary (hashes to 3c896d01...).

Which is preferred?
