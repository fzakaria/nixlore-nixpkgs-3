From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Closure size WIP
Date: Tue, 26 Jan 2016 00:23:24 +0000
Message-ID: <11597.c174743990@nixpkgs.nixlore.dev>
In-Reply-To: <11597@nixpkgs.nixlore.dev>
References: <11597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11597#issuecomment-174743990
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Jan 25, 2016 at 03:51:01PM -0800, Tuomas Tynkkynen wrote:

> Probably the subversion problem was caused by GCC 5 (which closure-size had but no longer seems to have) which had some changes in that area.

Some comment taken from my own unstaged commit:
```
Mysterious error "configure: error: failed to recognize APR_INT64_T_FMT on this platform" appeared,
usually it appears on OSX, not on linux. Openembedded's forum suggest
CPPFLAGS="-P" to fix it.

Short snippet from svn's autocrap illustrating problematic place:
140           if test "x$svn_cv_pycfmt_apr_int64_t" = "x"; then
141             AC_EGREP_CPP([MaTcHtHiS +\"lld\" +EnDeNd],
142                          [#include <apr.h>
143                           MaTcHtHiS APR_INT64_T_FMT EnDeNd],
144                          [svn_cv_pycfmt_apr_int64_t="L"])
145           fi

I think line numbering can smash this magic, so disable it with `-P`

```
