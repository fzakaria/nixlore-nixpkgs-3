From: "dwmw2" <dwmw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kexec-tools arch purity problem
Date: Tue, 25 Jun 2019 11:59:22 +0000
Message-ID: <56290.c505412952@nixpkgs.nixlore.dev>
In-Reply-To: <56290@nixpkgs.nixlore.dev>
References: <56290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56290#issuecomment-505412952
X-GitHub-Login: dwmw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you show precisely how kexec-tools's `configure` script is being invoked? It looks like it should do the right thing if both host and target are specified correctly...
```dnl -- Compilation platform configuration
dnl -- the host specifices the host machine for the kexec binary, the
dnl -- the target specifies the architecture of the kernel to be kexeced.
AC_CANONICAL_HOST
AC_CANONICAL_TARGET

dnl Compute ARCH from target cpu info
case $target_cpu in
        i?86 )
                ARCH="i386"
                ;;
        powerpc )
                ARCH="ppc"
                SUBARCH="BE"
                ;;
        powerpc64 )
                ARCH="ppc64"
                SUBARCH="BE"
                ;;
        powerpc64le )
                ARCH="ppc64"
                SUBARCH="LE"
                ;;
        aarch64* )
                ARCH="arm64"
                ;;
        arm* )
                ARCH="arm"
                ;;


```
