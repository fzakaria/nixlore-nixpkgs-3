From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systematize the error-prone stdenv bootstrapping dance
Date: Fri, 28 Oct 2016 15:08:46 +0000
Message-ID: <11486.c256946390@nixpkgs.nixlore.dev>
In-Reply-To: <11486@nixpkgs.nixlore.dev>
References: <11486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11486#issuecomment-256946390
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe my follow-up on my PR above would do this "constructively". The basic idea is to have a runtime package set, and buildtime package set, which callPackage splices together for backwards compat.

For cross compiling you have: last normal stage->cross compile build stage with build = host != target, and then run stage with build != host = target. Note how this correctly makes a build dependency of a build dependency built normally.

For bootstrapping:

Phase0Build is bootstrap tarball

PhaseN+1Build is overridden with exactly the desired build deps from the previous phase, and fixed with itself as _it's_ build package set.

PhaseN uses phaseNBuild as build packages, si the previous phase is purged at runtime.

I'll wrote a code quote when I am off phone.
