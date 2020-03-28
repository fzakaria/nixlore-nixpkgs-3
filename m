From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvtm doesn't build for aarch64
Date: Sat, 28 Mar 2020 07:45:15 +0000
Message-ID: <83575.c605409611@nixpkgs.nixlore.dev>
In-Reply-To: <83575@nixpkgs.nixlore.dev>
References: <83575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83575#issuecomment-605409611
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I also tried `nix-build nixpkgs.pkgsCross.aarch64-multiplatform.dvtm`, which needed an older version of gcc but resulted in the same error. That made me think that it was only the unstable branch's version that had the problem, but then I tried this:

````
[root@florp:~]# uname -a
Linux florp 5.4.24 #1-NixOS SMP Thu Mar 5 15:43:52 UTC 2020 aarch64 GNU/Linux

[root@florp:~]# nix-shell -p dvtm
these paths will be fetched (0.35 MiB download, 1.65 MiB unpacked):
  /nix/store/3jziflvg7fjsi8jky66k4zcwmiphxwy5-gnumake-4.2.1
  /nix/store/k264gscm2sizks1nxkhh83crnk8vrl9b-hook
  /nix/store/xfcixd8vxx2j4iyvqkhv13qzhap05y0h-gnu-config-2019-04-15
  /nix/store/xvmk53zfxn4pc0s1s9y908320mkf0rqf-stdenv-linux
  /nix/store/ycvn7bxzr2y52f9srwxy2l4228cv6s3m-patchelf-0.9
  /nix/store/ykqn989l6yawb5bxd1dxibwcy444yp5a-bash-interactive-4.4-p23-dev
copying path '/nix/store/ykqn989l6yawb5bxd1dxibwcy444yp5a-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xfcixd8vxx2j4iyvqkhv13qzhap05y0h-gnu-config-2019-04-15' from 'https://cache.nixos.org'...
# ...

[nix-shell:~]# dvtm -v
dvtm-0.15 © 2007-2016 Marc André Tanner
````
I already have dvtm installed on my baremetal aarch64 system, and it didn't use that store path (I wouldn't expect it to with nix-shell)--It still downloaded paths like when cross-compiling, yet it worked. I guess it's a problem with cross-compiling?

I'm currently trying to x-compile for armv6l on my aarch machine just to see what happens. **e:** same error.

Another note: the version called 'dvtm-unstable' has behaved exactly the same in every situation so far.
