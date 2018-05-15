From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMD or related packages are broken on NixOS 18.09
Date: Tue, 15 May 2018 22:20:04 +0000
Message-ID: <40461.c389331863@nixpkgs.nixlore.dev>
In-Reply-To: <40461@nixpkgs.nixlore.dev>
References: <40461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40461#issuecomment-389331863
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I mean is the fact that a a package somehow broke on Nix related to that issue?

No, I don't think so. There are always a number of broken builds on the master branch. The channel doesn't advance for other reasons unrelated to the build failure you encountered.
 
I understand your frustration. Please let me explain how this works: 

> I do not understand why it is building in the first place. Isn't the cache supposed to handle that? Also, how did a broken package make it into nixpkgs. Doesn't hydra check for that?
...
I understand that I am using the unstable branch, but, as I understood, that does not invalidate any of the protections set into place to stop broken packages from shipping.

A package that didn't build successfully on hydra is not in the cache, so nix will try and build it locally. The `nixos-unstable` channel advances when a defined subset of packages build and a set of automated tests run successfully. It does _not_ guarantee that every single package builds and is usable. That would not be feasible on an unstable development branch which constantly changes.

If you require a stable work environment I recommend you use the stable `nixos-18.03` channel.

That said, I hope the package will be fixed soon.
