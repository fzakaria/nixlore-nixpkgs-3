From: "wilfreddenton" <wilfreddenton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Sun, 06 May 2018 22:49:51 +0000
Message-ID: <40039.c386922880@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-386922880
X-GitHub-Login: wilfreddenton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above worked for me. It finished by printing out `"1.11.1"`. It did also say `ignoring (possibly broken) abi-depends field for packages`; now sure what that means. Any ideas on why this works but doesn't when I just install `gpgme` by itself? I'm guessing somewhere in the Nix machinery it knows `bindings-gpgme` depends on `gpgme` and so it installs it in a specialized way?

At the moment I'd like to avoid having Nix manage all the haskell packages. My goals is to slowly move the organization I work at towards Nix. I think a good first step would be to provide developers with a reproducible development environment that contains all the non-haskell deps.
