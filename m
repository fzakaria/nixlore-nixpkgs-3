From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Replace overridePythonAttrs with overrideArgs, add for Rust and Go as well
Date: Sun, 06 Jan 2019 02:21:30 +0000
Message-ID: <46842.c451709353@nixpkgs.nixlore.dev>
In-Reply-To: <46842@nixpkgs.nixlore.dev>
References: <46842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46842#issuecomment-451709353
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `buildPython*` function calls `stdenv.mkDerivation` with a modified set of arguments that were passed to itself. In the case of Python packages there is no valid reason for using `overrideAttrs` anymore. Seeing that, and assuming it's the same for other `build*Package` functions, we could say these `build*Package` functions should simply use `overrideAttrs` for overriding the call to them.

Interesting. Indeed, I'm having trouble thinking of a situation in which I'd want to call overrideAttrs on a Python/Go/Rust package -- if the build*Package function is sufficiently customisable, it should be possible to change everything I could possibly want to change through that. My one concern with such an approach is that it could be surprising to have overrideAttrs do different things depending on how mkDerivation was ultimately invoked, but I think it could be argued that the current situation, where using overrideAttrs will just break things and there's no supported way to eg add patches at all is even more surprising.
