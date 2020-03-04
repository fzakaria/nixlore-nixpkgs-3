From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: Place target system libraries in a separate output
Date: Wed, 04 Mar 2020 16:39:45 +0000
Message-ID: <81716.c594650260@nixpkgs.nixlore.dev>
In-Reply-To: <81716@nixpkgs.nixlore.dev>
References: <81716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81716#issuecomment-594650260
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 looks like it, though some libraries for GCC's host platform (i.e. the build platform for things built with that gcc) would still be in the `lib` output, no? I'll try cross-compiling Nix against that PR and see if there is still build-system pollution in the closure.
