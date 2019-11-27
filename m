From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build bazel on non-NixOS
Date: Wed, 27 Nov 2019 23:39:38 +0000
Message-ID: <66311.c559286742@nixpkgs.nixlore.dev>
In-Reply-To: <66311@nixpkgs.nixlore.dev>
References: <66311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66311#issuecomment-559286742
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexvorobiev If your analysis is correct then bazel should be broken for you even if you install it without nix (as long as you unset $USER). Perhaps this should be reported upstream so that bazel would handle this case more gracefully? If you want a solution with a nix overlay such that propagates into the other builds, then, I think, you could try adding a setupHook to bazel derivation, in that script you could set $USER.
