From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Tue, 09 Feb 2016 21:37:28 +0000
Message-ID: <12895.c182087046@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-182087046
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin your evaluation error with `hardening.foo` is due to your hardening arguments making their way down to the underlying derivation. Nix assumes that all parameters to `derivation` (the builtin underlying `mkDerivation`) should be stringified and put into the environment of the underlying script. That's not as important in our case, but is still happening with your code. When you had `hardening_foo`, that was a boolean so could easily be stringified. When you wrote `hardening.foo`, that turned into a dict-valued attribute called `hardening` to `derivation`, and when Nix tries to stringify `hardening`, it doesn't know what to do.
