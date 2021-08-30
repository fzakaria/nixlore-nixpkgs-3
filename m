From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 30 Aug 2021 13:07:06 +0000
Message-ID: <9415.c908326829@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-908326829
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The wrapper tool linked earlier is a pretty good solution imo.
> 
> While the wrapper tool did work well for _running_ a program, it didn't work well when I wanted to build a program of mine that I wanted to be able to run _without_ the wrapper on a non-Nix computer.
> 
> So essentially it works if you only want to use the built program yourself. Not for allowing you to make a reproducible build environment for a GL program that you can distribute to other people.

Hello, `nixGL` author there.

I perfectly understand the problem you are describing. Unfortunately that's not "trivial" to do if you don't know beforehand the GL driver available on the system on which you want to distribute.

You can however:

- Distribute a binary correctly wrapped if you know the target system
- Write a wrapper which runtime detect the needs and then build / setup `nixGL` accordingly on the targeted system.

I highly encourage you to join the `nixGL` issue tracker and discuss your use case so we may be able to provide a more robust solution. Unfortunately, I'm really busy with life here and I don't have much interest for nixGL anymore (I'm not working in the computer graphics industry anymore, neither do I have nvidia hardware available), so I'm not allocating much time on the maintenance.
