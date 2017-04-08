From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it still worth splitting up gcc/gfortran/etc. into completely separate derivations?
Date: Sat, 08 Apr 2017 12:58:59 +0000
Message-ID: <24708.c292716416@nixpkgs.nixlore.dev>
In-Reply-To: <24708@nixpkgs.nixlore.dev>
References: <24708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-292716416
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Nix has various use cases. One of them is that whoever deployed something knows what exactly got deployed due to the cryptographic guarantees. 

You just want to be able to quickly iterate. Nix currently does not support that. 

What you are doing is that you have a particular problem (making small changes induces a long delay) and then you generate some solutions in that in a couple of minutes and share that with the rest of the world instead of taking the time to write down exactly what you want.

Nix could easily have a mode where the supplied cryptographic properties can be programmatically *disabled* for example. This is just one way to get around the problem.

Another one is to provide a compiler cache, perhaps one which is even shared across everyone who is running Nix globally (which could be done if it was done in a *very* secure manner).

Yet another way to solve the problem of support for a particular language would be to kill gcc support entirely. It's not as if gcc is a high quality compiler and its build system also leaves much to be desired. 

If a build system for a particular project is not incremental, we could also make it such that it becomes incremental if upstream absolutely doesn't want to cooperate.

Finally, a problem I have with the issue you have submitted (and many others also do) is that it is not at all clear how much better it needs to be before such an issue is considered done. We don't even have metrics in this case saying how long it currently takes on even a given piece of hardware, let alone something standardized (I am sure that can be found in Hydra, but the issue reporter should do that work).

In order to compute the answer to your question, we would first need to know how long gcc would still exist within the context of NixOS (which even depends on individual participants) and how much it would cost to bring it to some required level assuming the specification for what you want is made clear. 

I have no doubt that one could do incremental builds of gcc in 10 seconds; it's just that you would have to discard gcc's build infrastructure completely and it would cost a pretty penny. 

Just to be clear; I also generated the above solutions in a couple of minutes. Do not interpret these as if I *propose* these as solutions. There is no point in thinking about a solution if there isn't even a clear problem to solve.
