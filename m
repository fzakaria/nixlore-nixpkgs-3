From: "Shimuuar" <Shimuuar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds use C-specific flags during Fortran builds
Date: Mon, 31 May 2021 12:54:44 +0000
Message-ID: <27218.c851471862@nixpkgs.nixlore.dev>
In-Reply-To: <27218@nixpkgs.nixlore.dev>
References: <27218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27218#issuecomment-851471862
X-GitHub-Login: Shimuuar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it isn't. On release-20.09 branch warning is still present. I tried to test it with commit 4c4a45e284cd505976618825eff9b5e44332d0cf on release-21.05 and it still persists. Test is easy. Compile hello world

```fortran
      program hello
      print *, 'Hello, World!'
      end program hello
```

Then you get following warnings
```
$ gfortran hello.for 
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: '-Werror=' argument '-Werror=format-security' is not valid for Fortran
```
