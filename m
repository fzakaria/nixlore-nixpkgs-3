From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beamPackages.hackney doesn't build
Date: Mon, 01 May 2017 14:45:27 +0000
Message-ID: <25363.c298346089@nixpkgs.nixlore.dev>
In-Reply-To: <25363@nixpkgs.nixlore.dev>
References: <25363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25363#issuecomment-298346089
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Disclaimer: I am not familiar with Erlang, Mix, etc.**

Yes.
```
building
warning: the VM is running with native name encoding of latin1 which may cause Elixir to malfunction as it expects utf8. Please ensure your locale is set to UTF-8 (which can be verified by running "locale" in your shell)
warning: variable "deps" does not exist and is being expanded to "deps()", please use parentheses to remove the ambiguity or change the variable name
  mix.exs:9

warning: variable "package" does not exist and is being expanded to "package()", please use parentheses to remove the ambiguity or change the variable name
  mix.exs:10

** (Mix) Hex is running in offline mode and the registry entry for package idna is not cached locally
builder for ‘/nix/store/gxfl7wlxa002mcpcwhxajdjj34jgca39-hackney-1.6.0.drv’ failed with exit code 1
```

From [Mix 1.3.2 release notes](https://github.com/elixir-lang/elixir/releases/tag/v1.3.2), it seems like `MIX_NO_DEPS` was introduced for Nix. There is little documentation on the option, but from what I see, it should be fine to use here. So I would try that.

Also, could the missing metadata be caused by `idna` being built with `buildRebar3` and not `buildMix`?
