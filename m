From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic: do not propagate builds with `nix-support/propagated-build-inputs`
Date: Sun, 29 Mar 2020 21:54:41 +0000
Message-ID: <83667.c605707798@nixpkgs.nixlore.dev>
In-Reply-To: <83667@nixpkgs.nixlore.dev>
References: <83667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83667#issuecomment-605707798
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's my understanding as well, the `dev` outputs are always transitively propagated.  One thing I'm not entirely sure of though is whether a multiple-output package that has a `setupHook` still has all of its transitive setupHooks executed for a `dev` dependency, like it will for `propagatedBuildInputs` or direct `buildInputs`.
