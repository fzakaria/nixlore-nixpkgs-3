From: "aantron" <aantron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: use independent source from lwt
Date: Tue, 07 Jan 2020 10:15:27 +0000
Message-ID: <77182.c571524057@nixpkgs.nixlore.dev>
In-Reply-To: <77182@nixpkgs.nixlore.dev>
References: <77182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77182#issuecomment-571524057
X-GitHub-Login: aantron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tagging Lwt maintainer @aantron for confirmation.

The above is indeed the case. `lwt_ppx` and `lwt` are released from a monorepo, but have separate release cycles and separate version numbers. For example, at the moment, the absolute latest `lwt` is 5.1.1, and `lwt_ppx` is at 2.0.0. A release of one package from the monorepo does not necessarily imply a release of the other (nor of the third package in the monorepo, `lwt_react`); however, the release tarball will contain the code of both, because it is a snapshot of a monorepo. Dune (the OCaml build system) "knows" how to build only the right package from this tarball, and ignore the code of others. While the unreleased packages in the tarball are not generally outright *broken*, they are often in a development state, with development dependencies still baked in, so it is not correct to assume that they can be built in release mode from the tarball, and it's not safe to treat each tarball as a release of all the packages.
