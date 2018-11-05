From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Description of localSystem is not helpful
Date: Mon, 05 Nov 2018 16:58:55 +0000
Message-ID: <49510.c435951017@nixpkgs.nixlore.dev>
In-Reply-To: <49510@nixpkgs.nixlore.dev>
References: <49510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49510#issuecomment-435951017
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that NixOS would be better off with a 'host' and 'target' option. Conceptually:
> 
> * host: where it's built
> * target: the system type that the NixOS instance will be compiled for

You're going to need a 3rd one for Nixpkgs no matter what. Consider building a C compiler where you have one machine that it is built /on/, one machine where it will be /run/, and another machine that it emits code for. NixOS modules should only have to worry about ```pkgs.buildPlatform``` and ```pkgs.hostPlatform```. I agree that the naming is bad but I think this new scheme would lead to more confusion.

@shlevy has a rename that seems like an improvement in #36217. Basically we rename them to build, run, and emit to eliminate confusion from host and target.

> This should probably have been represented as
> 
> * `nixpkgs.system`: target
> * `nixpkgs.hostSystem`: host
> 
> They should both default to the current system.
> 
> Is it too late for this?

Again, not convinced this is better. I would name them "targetSystem" and "buildSystem" to clarify the confusion from "host". "host" in Nixpkgs means where you run stuff on, not where you are building it.
