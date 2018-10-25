From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 25 Oct 2018 10:22:08 +0000
Message-ID: <46534.c432997456@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-432997456
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Is the following error a glibc issue or related to the builder:
```
[Run cross-compilation jobset] builder for '/nix/store/8fcx14mfnlzm03704dwy03ldnsjgy490-glibc-2.27-x86_64-linux-gnu.drv' failed with exit code 1; last 10 log lines:
[Run cross-compilation jobset]   rm -f /private/var/folders/lg/gsg812dx2llcqvrxfchsngn80000gp/T/nix-build-glibc-2.27-x86_64-linux-gnu.drv-0/build/localedata/stamp.os; > /private/var/folders/lg/gsg812dx2llcqvrxfchsngn80000gp/T/nix-build-glibc-2.27-x86_64-linux-gnu.drv-0/build/localedata/stamp.os
[Run cross-compilation jobset]   make[2]: Leaving directory '/private/var/folders/lg/gsg812dx2llcqvrxfchsngn80000gp/T/nix-build-glibc-2.27-x86_64-linux-gnu.drv-0/glibc-2.27/localedata'
[Run cross-compilation jobset]   make  subdir=iconvdata -C iconvdata ..=../ subdir_lib
[Run cross-compilation jobset]   make[2]: Entering directory '/private/var/folders/lg/gsg812dx2llcqvrxfchsngn80000gp/T/nix-build-glibc-2.27-x86_64-linux-gnu.drv-0/glibc-2.27/iconvdata'
[Run cross-compilation jobset]   extra-module.mk:11: *** Too many open files.  Stop.
[Run cross-compilation jobset]   make[2]: Leaving directory '/private/var/folders/lg/gsg812dx2llcqvrxfchsngn80000gp/T/nix-build-glibc-2.27-x86_64-linux-gnu.drv-0/glibc-2.27/iconvdata'
[Run cross-compilation jobset]   make[1]: *** [Makefile:215: iconvdata/subdir_lib] Error 2
[Run cross-compilation jobset]   make[1]: Leaving directory '/private/var/folders/lg/gsg812dx2llcqvrxfchsngn80000gp/T/nix-build-glibc-2.27-x86_64-linux-gnu.drv-0/glibc-2.27'
[Run cross-compilation jobset]   make: *** [Makefile:9: all] Error 2
[Run cross-compilation jobset]   builder for '/nix/store/8fcx14mfnlzm03704dwy03ldnsjgy490-glibc-2.27-x86_64-linux-gnu.drv' failed with exit code 2
```
i was trying to build openjdk with cross-compilation after the PR merge.
