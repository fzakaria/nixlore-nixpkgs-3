From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect on non-NixOS
Date: Wed, 27 Sep 2017 10:57:31 +0000
Message-ID: <29064.c332485174@nixpkgs.nixlore.dev>
In-Reply-To: <29064@nixpkgs.nixlore.dev>
References: <29064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29064#issuecomment-332485174
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently having this problem as well:
- Installed `sublime3` and `ctags`.
- Installed the `CTags` package inside sublime.
- Try to run ctags from within sublime leads to:
```
sort: relocation error: /nix/store/bwax7l3946zn3l806727sd1fk8ssjgpv-glibc-2.25-49/lib/libdl.so.2: symbol _dl_catch_error, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
ctags: cannot sort tag file : No such file or directory
```
I've worked around this issue by installing `nixpkgs.coreutils`, to get the `sort` command from `nixpkgs`.
