From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Fri, 04 May 2018 17:47:18 +0000
Message-ID: <18315.c386676553@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-386676553
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've tried in earnest over the last three months to make `nix-shell` an integral part of my workflow, and I have to say at this point that it's still very much inferior to `myEnvFun`, on multiple counts. Here are all the problems I'm still having with it, none of which are a problem for `myEnvFun`:

  - `nix-shell` always uses `<nixpkgs>`, despite giving it a different path (see https://github.com/NixOS/nix/issues/459, linked above). For my use case, this means I have to hack the `default.nix` file to use `<darwin>` for all of my projects.

  - You cannot copy the closure for a `nix-shell` environment after it is built, requiring that all machines redo that work. I currently work around this by copying every file from `/nix/store` to my other machines -- since that's faster than rebuilding everywhere -- but it's still quite inefficient to solve this problem.

  - `nix-shell` appears to randomly decide that it needs the Internet to build your shell. This happened to me on the airplane the other day, in mid-air: I hadn't changed anything in my Nix configuration, nor in my system configuration, nor even in the dependencies of my project, yet I couldn't enter `nix-shell` because it suddenly required the Internet. The fix: enter the `myEnvFun` I keep around with the same environment, since that *never* asks for the Internet after being built.

  - You cannot "upgrade all of your nix-shells" with a single command. Instead, it must be done shell by shell, using hand-rolled scripting that's much easier to get wrong than `nix-env -u --leq`.

  - You must manually manage GC roots to avoid your nix-shell dependencies from being garbage collected, especially if you have multiple projects pinned to different versions of their related dependencies.

So far, the only upside I've discovered with using `nix-shell` is that I can use `haskellPackages.developPackage` so that it provides whatever Haskell dependencies my project thinks it needs, rather than a static list I must keep in my Nix configuration. This is quite cool.

In sum, if the above issues concerning `nix-shell` could be fixed, I'd happily switch to it for its per-project convenience. But until then, the risk of not being able to use `nix-shell` at all when the internet is missing is a show-stopper. Please keep `myEnvFun` around until at least that is fixed!
