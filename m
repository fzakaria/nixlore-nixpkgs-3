From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.gnu64.stdenv does not build
Date: Sun, 11 Aug 2019 06:01:29 +0000
Message-ID: <66288.c520202868@nixpkgs.nixlore.dev>
In-Reply-To: <66288@nixpkgs.nixlore.dev>
References: <66288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66288#issuecomment-520202868
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into the issue further. The cause is because while cross-compiling `binutils`, aka `stdenv.cc.bintools`, the `--target` flag is conditionally added depending of the predicate `stdenv.targetPlatform != stdenv.hostPlatform`. It seems, correct me if I am wrong, that the `configure` script will build the tools without platform prefix if `--target` designates the same target triple as the host platform.

Also, equality between attribute sets is intentional. However we do not have functional extensionality, and `stdenv.targetPlatform` contains functions such as `isCompatible`. In this case, because `stdenv.targetPlatform` and `stdenv.hostPlatform` are constructed at different times, the equality check always fails and cross-compilation always kicks in.
