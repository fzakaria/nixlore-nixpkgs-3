From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scilab is outdated and fails to build
Date: Mon, 04 Jul 2016 22:23:26 +0000
Message-ID: <16209.c230359832@nixpkgs.nixlore.dev>
In-Reply-To: <16209@nixpkgs.nixlore.dev>
References: <16209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16209#issuecomment-230359832
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the old package,   using USE_INTERP_RESULT and USE_INTERP_ERRORLINE in CFLAGS for make would get rid of the TCL/TK errors. However, there seems to be a compilation issue with `routines/system` folder possibly due to a `gfortran` [bug](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=41154). It seems a gfortran bug, because the code in question looks legal.

```
msgs.f:85:25:
       write(buf(1:5),'(1pI5)') ierr
                         1
Error: Comma required after P descriptor in format string at (1)
```
