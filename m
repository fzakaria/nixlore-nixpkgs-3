From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 17:30:45 +0000
Message-ID: <6342.c74426979@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74426979
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

> The way I read it, the current homepage is only temporarily stripped down, because it will get rewritten. Or did I misunderstand?

Yes, I understood something along those lines too.

>  (microscheme.org isn't going away, is it?)

I do not think so.

> The homepage points to the canonical github repo, and the github repo points to microscheme.org. This way I know that the nix package expression you're adding is the official repo, and not some arbitrary fork.

Right. I already fixed it locally.
But I did not push because I have not yet wrapped (:D) my head around the `wrapProgram` yet.

> I think they document that you have to install avr-gcc and avrdude because they assume that the user is building from the git repo. This PR is about adding microscheme as a package, and as such, it should automatically pull in everything needed for it be useable out of the box. If not, humans have to do the work the package system.

Almost right.
It's not for compile but for runtime.
All the more reason to do as you propose!

> To clarify: avr-gcc and avrdude are not necessary to build microscheme, but they are necessary to use it. (Without them, microscheme will just compile programs to assembly.) They should definitely be prerequisites for any microscheme package.

This confirms @bjornfor's point. Thanks.

Cheers,
