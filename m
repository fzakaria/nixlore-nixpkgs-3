From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: use pkgsHostTarget for gfortran
Date: Tue, 26 May 2020 22:07:48 +0000
Message-ID: <88984.r418712964@nixpkgs.nixlore.dev>
In-Reply-To: <88984@nixpkgs.nixlore.dev>
References: <88984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88984#pullrequestreview-418712964
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is good. Sometimes I like to do things like:
```nix
pkgsBuildBuild.targetPackages.stdenv.cc
pkgsBuildHost.targetPackages.stdenv.cc
pkgsBuildTarget.targetPackages.stdenv.cc
```
where the `targetPackages` and `stdenv` effectively "cancel out", and then the `pkgsXxxYyy` says the host and target platform of the tool, but that doesn't really apply here.
