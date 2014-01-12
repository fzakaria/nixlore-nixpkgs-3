From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sun, 12 Jan 2014 14:04:31 +0000
Message-ID: <1407.c32123166@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-32123166
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have an option to mark nixos modules/options as
experimental.
On Jan 12, 2014 3:03 PM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> Still i think having module is better than not having a module. Kippo
> would need a rewrite anyway, so if and if ever these things get patched, it
> can be updated later. Just don't merge it in stable and everything should
> be fine.
> On Jan 12, 2014 1:14 PM, "Peter Simons" notifications@github.com wrote:
> 
> > NixOS is a superset of Nixpkgs, which means that NixOS can see all of
> > Nixpkgs, but Nixpkgs cannot see NixOS. This is necessary because people use
> > Nixpkgs on all kinds of platforms, like Darwin, BSD, or even other Linux
> > distributions, so we cannot assume that any of NixOS is available when
> > building those packages,
> > 
> > The way to go is to make the kippo build configurable by passing all
> > important run-time paths as arguments to the build function. Anyone who
> > wants to install the package with non-default paths can then override those
> > values on his/her local system. The NixOS module would do that, too; i.e.
> > it would override the arguments passed to pkgs.kippo with those values
> > defined by the user.
> > 
> > Note, however, that the best possible solution is to make all paths
> > configurable at _run-time_. If kippo doesn't allow paths to be
> > configured on the command line, the shell environment, or some config file,
> > then this is a bug, IMHO, and you should probably contact upstream and ask
> > that they extend the code appropriately.
> > 
> > —
> > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1407#issuecomment-32121085
> > .
