From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs doesn't select correct /bin/sh for cross builds
Date: Thu, 15 Dec 2016 23:06:47 +0000
Message-ID: <21138.c267471162@nixpkgs.nixlore.dev>
In-Reply-To: <21138@nixpkgs.nixlore.dev>
References: <21138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21138#issuecomment-267471162
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it safe to assume `/bin/{ba,a}sh` are the only paths that will ever realistically have this problem? If so, how and where would we pull in `bash.crossDrv` as a buildInput without it clobbering the native /bin/sh used by stdenv to run the builder? Once we're already executing `patchShebangs`, it's too late to find any `.crossDrv`s.

This problem overlaps with another, #21191, which is that crossDrvs clobber stdenv's binaries in the PATH.

The best solution I can come up with is to manually include `bash` in `buildInputs` of e.g. glibc, add logic in pks/stdenv/generic/setup.sh to not add `${bash.crossDrv}/bin` to the PATH when crossbuilding, based on some new derivation attr like `excludeBuildInputsFromPath = [ bash ];`, then search `$crossPkgs/bin` during `patchShebangs`, independently of what's set in the PATH.

Or we could just make setup.sh smarter about importing /bin/ PATHs that contain elements of the stdenv, namely: `coreutils bash busybox`.
