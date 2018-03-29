From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm packages and toolchain currently broken
Date: Thu, 29 Mar 2018 18:40:31 +0000
Message-ID: <38023.c377332970@nixpkgs.nixlore.dev>
In-Reply-To: <38023@nixpkgs.nixlore.dev>
References: <38023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38023#issuecomment-377332970
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`process` is a core package that comes with `ghc`. Attempts to use any other version than the one the compiler provides will almost certainly result in link-time errors later on or, even worse, the resulting binary will flat out crash. I don't think that override for `concurrent-output` is the way to go.

Generally speaking, the `elm` derivation is quite a mess and it does all kinds of things that are hacks (like resetting the version string of `http-client-tls` in an attempt to get a different version). It might be possible to add another kludge on top of those to make the build succeed again, I suppose, but I think that this derivation is built on sand and it needs some major clean-up to be stable.
