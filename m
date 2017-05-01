From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 16:24:55 +0000
Message-ID: <25304.c298366676@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298366676
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>can use more human ways of spreading the message around like adding
>instructions for turning this on in the PR template but I'd rather default

Also tagging people who broke tarball eval with an explanation of the
problem seems to create some progress.

Maybe a special environment variable that makes stdenv return strict or
lax mkDerivation could be a good solution? If we set the lax variable 
value for Hydra and `nix-env -qa`, but not `test-eval-release.sh`,
tarball build or `nix-build`/`nix-env -iA`, we could have the best of
both worlds…
