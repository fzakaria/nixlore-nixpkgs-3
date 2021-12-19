From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Sun, 19 Dec 2021 20:25:55 +0000
Message-ID: <21751.c997455451@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-997455451
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look at this!

Does this work for cross? If I understand correctly, `CC_FOR_BUILD` is supposed to be a compiler that produces binaries for the same architecture it runs on (that is, host == target for `CC_FOR_BUILD`), while `$CC` is not if you're cross-compiling. Setting `CC_FOR_BUILD` manually (perhaps to something else) looks like the way to go, though.

Edit: Indeed, adding `"CC_FOR_BUILD=${buildPackages.stdenv.cc}/bin/cc"` and `"CXX_FOR_BUILD=${buildPackages.stdenv.cc}/bin/c++"` to `configureFlags` (and ensuring `buildPackages.stdenv.cc` is in `depsBuildBuild`) seems to be an effective workaround for Singular.
