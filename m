From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: go: cycle detected in the references of ... (a private go package)
Date: Sun, 08 Oct 2017 08:36:13 +0000
Message-ID: <18131.c334991739@nixpkgs.nixlore.dev>
In-Reply-To: <18131@nixpkgs.nixlore.dev>
References: <18131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18131#issuecomment-334991739
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done a little research. The `$out/lib` rpath is added by `stdenv` through `NIX_LDFLAGS` env. variable. However, this path is removed on Linux when shrinking rpath with `patchelf`. But there is no equivalent of this for Darwin.

I'm using another solution by adding `NIX_NO_SELF_RPATH = true;` into a derivation to turn off the default behavior of `stdenv`. I think this could be added to `goBuildPackage` safely because I don't see a way the  `$out/lib` path could exist in a standard go derivations.
