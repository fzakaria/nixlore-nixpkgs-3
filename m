From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mount /nix/store in /tmp/nix/store by default, make nix closures deployable without root
Date: Mon, 27 Jan 2014 09:43:09 +0000
Message-ID: <1605.c33353048@nixpkgs.nixlore.dev>
In-Reply-To: <1605@nixpkgs.nixlore.dev>
References: <1605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1605#issuecomment-33353048
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's why would i just bind mount /nix/store to /tmp/nix/store, but i
agree that proper solution with user namespaces is needed.

Currently what i do for binary deployment on non-root non nix systems is
build packages for another prefix(/tmp/nix/store) and then wrapper/startup
script extracts that closure on every invocation, but is there any better
solution? I also tried fakechroot, but with no success.
On Jan 27, 2014 2:45 AM, "Shea Levy" notifications@github.com wrote:

> -1 from me. /tmp is _temporary_, from FHS:
> 
> Programs must not assume that any files or directories in /tmp are
> preserved between invocations of the program.
> 
> As time goes on and kernels update, this problem can be properly solved by
> user namespaces. In the mean time, I don't think doing something this
> semantically incorrect is actually a benefit. I wouldn't oppose work to
> make nixos be able to work with the store at an arbitrary location (I once
> made an attempt at that but made a dumb mistake and it was reverted and I
> didn't try again), after which you could of course do this on your own
> systems.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1605#issuecomment-33337356
> .
