From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mount /nix/store in /tmp/nix/store by default, make nix closures deployable without root
Date: Mon, 27 Jan 2014 01:45:19 +0000
Message-ID: <1605.c33337356@nixpkgs.nixlore.dev>
In-Reply-To: <1605@nixpkgs.nixlore.dev>
References: <1605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1605#issuecomment-33337356
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 from me. `/tmp` is _temporary_, from FHS:

> Programs must not assume that any files or directories in /tmp are preserved between invocations of the program.

As time goes on and kernels update, this problem can be properly solved by user namespaces. In the mean time, I don't think doing something this semantically incorrect is actually a benefit. I wouldn't oppose work to make nixos be able to work with the store at an arbitrary location (I once made an attempt at that but made a dumb mistake and it was reverted and I didn't try again), after which you could of course do this on your own systems.
