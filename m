From: "bdarnell" <bdarnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockroachdb: 1.1.5 -> 2.0.0
Date: Sun, 15 Apr 2018 14:25:39 +0000
Message-ID: <38662.c381410564@nixpkgs.nixlore.dev>
In-Reply-To: <38662@nixpkgs.nixlore.dev>
References: <38662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38662#issuecomment-381410564
X-GitHub-Login: bdarnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs a little work: the Go version pin in all-packages.nix needs to be removed, and on darwin it requires libedit (this is an undocumented dependency because we didn't contemplate darwin build environments that don't include things that are present in the default xcode install)

I'm working on an alternative PR that also refactors it to use stdenv.mkDerivation, since building cockroachdb from a source tarball is more like a standard tarball build that happens to depend on go than a typical go package.
