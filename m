From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Mon, 21 Dec 2026 10:40:33 +0000
Message-ID: <604762.c7909392059@nixpkgs.nixlore.dev>
In-Reply-To: <604762@nixpkgs.nixlore.dev>
References: <604762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604762#issuecomment-7909392059
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh. Yet another bug in `lib.extendMkDerivation`... The example usage they put in the docstring has exactly the same problem with its `specialArg` argument.

Maybe we should just accept that overriding the outer drv after the initial call isn't feasible right now? We don't have an actual usecase of anyone doing that, and I have a bit of trouble coming up with a situation where it would be useful (pretty sure the `pihole` case doesn't really need it even in the initial call, but I went with a zero-rebuild approach on their code anyway).
