From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Behaviour of .env in regards to buildDepends changed in 20.03
Date: Sun, 12 Apr 2020 15:29:01 +0000
Message-ID: <84070.c612633512@nixpkgs.nixlore.dev>
In-Reply-To: <84070@nixpkgs.nixlore.dev>
References: <84070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84070#issuecomment-612633512
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this looks correct to me. Nevermind the build-time vs run-time distinctions I am usually harping about. The most important thing to understand for this is just like the regular generic builder always did, the `env` now respects the different type of inputs parameters stating Haskell vs non-Haskell, and uses that instead of the predicate it used to sift between the combination of everything before.

tl;dr `buildDepends` and `<comp-flavor>Depends` items always *don't* become `buildInputs` in env, and instead get passed on to the `ghcWithPackages`, while `extraLibraries` and `<comp-flavor>SystemDepends` do become `buildInputs`. On the build-time deps side, including the tools, whether or not something was written in Haskell doesn't matter, so they all become `nativeBuildInputs`.
