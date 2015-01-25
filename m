From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compilation regression due to CC and CXX being set
Date: Sun, 25 Jan 2015 10:26:24 +0000
Message-ID: <5949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5949
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that commit 28b6fb61e651a3e2cca57d087781e7ba6ab45e7c broke cross compilation for the majority of packages, by setting CC and CXX to native compilers. In particular I'm getting an error in bash. It doesn't matter what the error is but it is clear that it's not using the right compiler from the configure output:

```
configure flags: --disable-static --prefix=/nix/store/jqpxcv13araqrsv54rwsq2qxg763qlfy-bash-4.3-p30-armv6l-unknown-linux-gnueabi --disable-readline bash_cv_job_control_missing=nomissing bash_cv_sys_named_pipes=nomissing --build=x86_64-linux --host=armv6l-unknown-linux-gnueabi 
configure: WARNING: unrecognized options: --disable-static
checking build system type... x86_64-pc-linux-gnu
checking host system type... armv6l-unknown-linux-gnueabi

Beginning configuration for bash-4.3-release for armv6l-unknown-linux-gnueabi

checking for armv6l-unknown-linux-gnueabi-gcc... cc
checking whether the C compiler works... yes
```

The problematic change is in `pkgs/build-support/gcc-wrapper/setup-hook.sh` where CC and CXX environment variables are assigned.

Note: there are other issues currently in nixpgks that are preventing actually testing this one.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5949
