From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Wed, 22 Dec 2021 20:34:31 +0000
Message-ID: <21751.c999860922@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-999860922
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I put no blame on autoconf. We simple should make sure that no compiler, unprefixed otherwise, can 
"leak" past the wrapper earlier the PATH.

Put simply, if the unwrapped provides prefixed, the wrapped should provide prefixed, and if the unwrapped provides unprefixed, the wrapped should also provide unprefixed.
