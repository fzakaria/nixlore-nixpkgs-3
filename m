From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Mon, 25 Apr 2016 22:33:14 +0000
Message-ID: <8247.c214551205@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-214551205
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real solution is to use the platform trust stores, but not all upstream projects support all platforms.

The second best solution is to periodically run something like https://github.com/raggi/openssl-osx-ca/blob/master/bin/openssl-osx-ca which dumps the trust store into a properly formatted file.

I am a big fan of storing global state in `/nix/etc` because, indeed, that is the one location under Nix control on all platforms. For backwards compatibility with existing installations, that can be a symlink to `/etc`.

So I propose that from now on all Nix-related global state is stored under `/nix/etc`, and that the Nix install script makes either a symlink to the trust store or runs a dump script for the platform and recommends running it periodically.
