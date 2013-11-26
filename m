From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should cabal.mkDerivation reset modification times?
Date: Tue, 26 Nov 2013 16:39:19 +0000
Message-ID: <1280.c29308159@nixpkgs.nixlore.dev>
In-Reply-To: <1280@nixpkgs.nixlore.dev>
References: <1280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1280#issuecomment-29308159
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catching this problem in the generic builder feels like overkill to me. I would just report the issue upstream. If upstream fixes the tarball, everything is fine. If upstream turns out to be unresponsive, then I'd rather add an `postUnpack` hook to the expression for this particular package.

Arguably, it might be a good idea to pass the `--touch` flag to `tar` in the generic builder stdenv, though, so that our builds never extract the time stamp information set in the source tarball. One problem with this might be that not all variants of tar support that flag, though.
