From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs default version / outdated nodejs
Date: Fri, 19 Feb 2016 10:10:42 +0000
Message-ID: <13103.c186148878@nixpkgs.nixlore.dev>
In-Reply-To: <13103@nixpkgs.nixlore.dev>
References: <13103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13103#issuecomment-186148878
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I didn't know there was another tool effort that can be used to
generate Nix expressions from NPM packages. If somebody really likes doing
(and maintaining!) it in such a way that it can cope with all the
(potential) future changes, that would be very nice! From my own
perspective, getting a generator to work is fun, but coping with all the
breaking changes in NPM (such as peer dependencies, flat-dependency
structure, because they do not seem to know how things should work either)
is a real pain and makes me quite sad!

At the same time, I have recently done some work on npm2nix as well (my
reegnineering branch, not the "vanilla" npm2nix) because my employer gave
me some time for it and they want some of their stuff to be fixed as well.
I started a new branch (reengineering2) from scratch that takes a
fundamentally different approach (
https://github.com/svanderburg/npm2nix/tree/reengineering2).

The old reengineering branch worked fine for all my Node.js 4.x-based
projects, but its biggest disadvantage was that it relied on building
configuration files in the instantiation phase. In the reengineering2
branch, I got rid of this approach and I compose the entire dependency
graph in one derivation. Also, with npm 3.x's flat dependency structure the
old approach no longer makes sense.

I also managed to almost simulate npm 3.x (that comes with Node.js 5.x)
flat-dependency behaviour, but there are still a few subtle issues which I
am still investigating at the moment. The README.md file of reengineering2
version is also still missing at this point, which also makes it a bit
impractical to use.

Anyway,

To me it does not really matter what approach we use. The problem is that
the set of NPM packages in Nixpkgs is broken for a quite a while and we
want to fix it.

Besides fixing it, I think many packages that we currently include should
not be in Nixpkgs. Libraries in NPM projects are stateful -- depending on
the state of the includer, NPM decides to which version a dependency
resolves. So it makes no sense to include library dependencies of a NPM
project from Nixpkgs. Instead, people should use a generator for their
private projects to see to which versions dependencies resolve.

The only NPM packages that should be in Nixpkgs IMO are:
- Command-line utilities/end-user programs
- Library packages that are dependencies of non-NPM packages

On Fri, Feb 19, 2016 at 8:50 AM, Sander van der Burg svanderburg@gmail.com
wrote:

> I believe Node.js 4.3.x is the LTS version whereas 5.x are feature
> releases. I still use 4.x for most of my projects.
> 
> I don't know what policy is best but making the LTS release the default
> wouldn't sound so bad to me.
> 
> Moreover, I have no clue in what direction the 5.x branch would go. Maybe
> they will do another major npm change that will break things.
> Op 19 feb. 2016 08:51 schreef "Tobias Pflug" notifications@github.com:
> 
> @zimbatm https://github.com/zimbatm I am interested in having a more up
> 
> > to date/usable nodejs integration in nix but I lack the experience to drive
> > it myself. I am however very willing to invest time.
> > 
> > I started to look into https://github.com/adnelson/nixfromnpm which in
> > my opinion should replace npm2nix because it does a way better job.
> > 
> > So is someone with enough experience available to step in and advise what
> > possible steps about updating nodejs packages would be ? You @zimbatm
> > https://github.com/zimbatm ? :)
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/13103#issuecomment-186107288.
