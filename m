From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-run and myEnvRun
Date: Fri, 27 Sep 2013 13:24:05 +0000
Message-ID: <1019.c25244554@nixpkgs.nixlore.dev>
In-Reply-To: <1019@nixpkgs.nixlore.dev>
References: <1019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1019#issuecomment-25244554
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm still not entirely convinced about the use case for this package. Is this really all that much better than saying `nix-build -A gcc; ./result/bin/gcc`? Apart from that:

The nix-run package lacks meta attributes. In particular, a longDescription would be useful given that there is no other documentation.

Filenames should not be in camel case, so please use my-env-run.nix instead of myEnvRun.nix. Also, since it's not a package itself, it should be moved to build-support.
