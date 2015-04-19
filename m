From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM tests should not depend on any specific VM technology
Date: Sun, 19 Apr 2015 19:57:00 +0000
Message-ID: <5241.c94309068@nixpkgs.nixlore.dev>
In-Reply-To: <5241@nixpkgs.nixlore.dev>
References: <5241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5241#issuecomment-94309068
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was just thinking a related (though independent) feature would be
to have isContainer = true configs throw errors if you try to do silly
things in them like change kernels or bootloaders.

On Sunday, April 19, 2015, William A. Kennington III <
notifications@github.com> wrote:

> A lot of these like the installer tests inherently depend on being inside a
> VM or some kind of mutable container and would be specific to the tech.
> Networking tests rely on being able to add kernel devices for testing
> network configuration. Otherwise, this could probably work for most other
> test cases.
> On Apr 19, 2015 11:21 AM, "Daniel Peebles" <notifications@github.com
> <javascript:_e(%7B%7D,'cvml','notifications@github.com');>> wrote:
>
> > [image: :+1:] [image: :+1:] [image: :+1:]
> >
> > My approach wouldn't be to auto-detect based on host, since as others
> > have
> > mentioned it could introduce nondeterminism. However, even the ability to
> > explicitly state that I'd like to run the suite using one particular
> > backend would be a big plus, or even doing so on a per-test basis.
> >
> > Ultimately, I'd probably just want to run many of my tests in NixOS
> > containers, since I'm using a lot of AWS and I can't run full-fledged
> > virtualization software efficiently inside an EC2 instance.
> >
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/5241#issuecomment-94303226.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5241#issuecomment-94307896.
