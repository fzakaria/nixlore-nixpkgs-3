From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Tue, 06 Nov 2018 09:11:15 +0000
Message-ID: <45463.c436181391@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-436181391
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I guess I didn't explain this very well.

I have a nix-shell environment which I use for research at work and which I rarely exit. I only get theano compilation errors with `/run/user` in there and only if I change the `$HOME`.

As I mentioned, I am not sure which version of `theano` (or `nixpkgs` in general) it uses since `theano` is installed directly in the environment derivation. I guess it is one from a (currently) stale version of `unstable`.

Unless we can track down the specific version of `theano` used there and unless the upstream version is susceptible to the same problem I don't think there is anything to resolve.
