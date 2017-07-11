From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve organization of PHP ecosystem
Date: Tue, 11 Jul 2017 19:23:36 +0000
Message-ID: <24432.c314545983@nixpkgs.nixlore.dev>
In-Reply-To: <24432@nixpkgs.nixlore.dev>
References: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-314545983
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of days ago, I implemented a very minimal prototype/proof of
concept implementation of composer2nix (
https://github.com/svanderburg/composer2nix). It can already be used for
some small/limited use cases. However, it is far from complete/functional
yet.

I thought I was the first one to start this effort, but a thorough search
revealed that somebody else did an attempt before me. Like my attempt, this
implementation is in the very early stages:
https://github.com/mogria/composer2nix . Furthermore, the project seems to
be inactive for a while.

I just contacted the author of the older implementation to see what his
plans are.

I only need it for a couple of side projects, but working on another
generator looks like a nice technical challenge.

On Tue, Jul 11, 2017 at 2:15 PM, Roger Qiu <notifications@github.com> wrote:

> Is there some sort of easy way to install new extensions for the current
> method of integrating nix with php? It appears that there's some sort of
> flag configuration on the interpreter default.nix. Perhaps overriding it
> and adding paths to the new extensions can work?
>
> Installing extensions and installing packages are slightly different. I
> think installing extensions may need to work like how we need to build a
> new python environment with packages by overriding the extraLibs
> property, while php packages are generally loaded project specific similar
> to npm. But unlike node, there's no global package loader part of the
> language specification, instead the community settled around "autoloader"
> variants, one of which is the composer autoloader, but there are other ones
> available too.
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-314457707>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABGY90pmbM-zkN6fO8xwQICUlTJCUraxks5sM4OCgaJpZM4Msefc>
> .
>
