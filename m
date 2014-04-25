From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc_multi: fix ldd on x86_64
Date: Fri, 25 Apr 2014 10:02:23 +0000
Message-ID: <2354.c41377105@nixpkgs.nixlore.dev>
In-Reply-To: <2354@nixpkgs.nixlore.dev>
References: <2354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2354#issuecomment-41377105
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The impact should not be "that" high since only packages that depend on glibc_multi and not on the default glibc will be rebuild.

These packages usually are any utilizing stdenv_32 or callPackage_i686 on x86-64.

It is also not directly needed for Steam to run games but to run Steam itself. The Steam install/update-wrapper script does look for missing libraries by using ldd and it will therefor fail with "missing libc.so.6". This particular behavior is also a bug of the Steam script because it does treat any fail of ldd equally to a miss of libc. Patching Steam won't work because it uses checksums and will reinstall and refetch its install base at every start.

However ldd of glibc_multi is generally broken for 32bit binaries so I would not put that much weight on the need to run Steam.
