From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Fri, 29 Jun 2018 02:25:25 +0000
Message-ID: <40689.c401228394@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-401228394
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you use bazel or bazel with `enableNixHacks` (`build-bazel-package` has hacks enabled)? Bazel does a lot of sandboxing when building, and Nix ironically requires tools it invokes to not do sandboxing, so the bazel derivation has some hacks you can enable to weaken the bazel sandbox. It doesn't remove it completely though, so there might still be situations where the environment isn't propagated or things like that.

I've hit similar issues and I think there's two different ways of going forward when using bazel in Nix:

1. Embrace the bazel sandboxing, don't attempt to interfere with it, and pass the nix overrides using the `--action_env`, `--copt`, `--linkopt` etc bazel flags.
2. Embrace the hacks, and patch bazel extensively to invoke only nix tools, and to propagate the environment to them.

I'm leaning towards (1), but that means bazel should use unwrapped tools in nix, not the wrappers.
