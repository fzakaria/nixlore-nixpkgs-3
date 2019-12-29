From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for mkDerivation
Date: Sun, 29 Dec 2019 06:01:31 +0000
Message-ID: <18678.c569477884@nixpkgs.nixlore.dev>
In-Reply-To: <18678@nixpkgs.nixlore.dev>
References: <18678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18678#issuecomment-569477884
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this moment we have at least three chapters of the nixpkgs manual devoted to this:

- https://nixos.org/nixpkgs/manual/#chap-stdenv
- https://nixos.org/nixpkgs/manual/#chap-meta
- https://nixos.org/nixpkgs/manual/#chap-multiple-output

They describes the arguments that `stdenv.mkDerivation` processes during evaluation and also those handled in bash by the setup.sh[1]. Then, there are infinite possible extensions that can be dynamically loaded. If some derivation sets, for example, a `dontUseCmakeConfigure` attribute, it's not the `stdenv` that knows how to handle it, it's the setup hook of cmake that is loaded by stdenv that interprets the value of the `$dontUseCmakeConfigure` environment variable. And pretty much the rest of the manual is devoted to documenting these extensions, and many of them are covered reasonably well, I think.

There are also user-provided extensions. And, indeed, there is no way to discover all loaded or available extensions and their options by any means other than just reading the code. I don't think many people are bothered too much by this. Once one gets a hang of the `stdenv` basics, then the code becomes the documentation. We do, for example, now render a (complete?) list of functions in `lib` sourced from the code. However, unlike functions from the `lib`, the hooks are defined in bash instead of nix, so they would be a bit harder to render directly into the documentation.

What I'm saying is that the documentation is now much better than it was in 2016, so I propose we close this issue as successfully resolved.

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh
[2] https://github.com/NixOS/nixpkgs/blob/124ec9c18e557e16109d77b8e93f75e3fe4a12a0/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L118-L121
