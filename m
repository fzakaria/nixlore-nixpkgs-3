From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages.systemFileio does not build on OS X 10.9
Date: Mon, 11 Aug 2014 18:22:07 +0000
Message-ID: <3540.c51819493@nixpkgs.nixlore.dev>
In-Reply-To: <3540@nixpkgs.nixlore.dev>
References: <3540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3540#issuecomment-51819493
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the test suite failure: it is possible to disable the test suite for Darwin machines. Check out the `textIcuDoCheckHook` in https://github.com/NixOS/cabal2nix/blob/master/src/Cabal2Nix/PostProcess.hs. If necessary, we could add a similar post-processing hook for `system-fileio`. Then the test suite would be disabled on Darwin, but not on other platforms.
