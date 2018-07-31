From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package duplicate dependencies and overriding nixpkgs pkgs
Date: Tue, 31 Jul 2018 09:24:45 +0000
Message-ID: <44255.c409155938@nixpkgs.nixlore.dev>
In-Reply-To: <44255@nixpkgs.nixlore.dev>
References: <44255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44255#issuecomment-409155938
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found that when attempting to build a complex Python application where itself and its dependencies uses matplotlib, it is possible to get this problem:

What does the dependency tree look like?

> The problem is that your dependencies may rely on the default `pkgs.matplotlib`, whereas your top level package may actually expect to use the `qt` backend.

Right, that's quite common and why we put this check in here, just to make sure you don't accidentally end up with multiple versions in a closure. Python doesn't support multiple versions of a package, so one should indeed override the value for the *whole* package set.

> My question here is, is this way that's expected to work? Is there no better way to do this? 

Almost. This is documented in the Nixpkgs manual, so I am not going to repeat it here. 

> It seems overly verbose to achieve this. 

Yes, it is. Maybe it will get better with https://github.com/NixOS/nixpkgs/pull/44196.
