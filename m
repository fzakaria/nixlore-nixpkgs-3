From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Wed, 22 Feb 2017 21:49:26 +0000
Message-ID: <18315.c281815457@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-281815457
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh Several of the environments that I define for use with `myEnvFun` involve *many* dependencies, so enumerating them with `nix-shell -p` would simply be unacceptable.  Also, I want to ensure that every dependency is rebuilt when I upgrade the environment; anonymously named dependencies passed to `nix-shell` may not still be available in the future, and if I'm on an airplane, that doesn't help.

So `myEnvFun` gives me a few things:

 1. A single name for a large set of dependencies that are not immediately accessible from my user environment.
 2. A convenient command to bring these dependencies into scope.
 3. Because of the relationship of the command to the dependencies, they are all upgraded together when using `-u --leq`.

As far as I can tell, `nix-shell` gives me none of these benefits.
