From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: are (mostly) broken
Date: Wed, 24 Dec 2014 13:32:22 +0000
Message-ID: <5450.c68052406@nixpkgs.nixlore.dev>
In-Reply-To: <5450@nixpkgs.nixlore.dev>
References: <5450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5450#issuecomment-68052406
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on replacing broken solution with working solution that needs
optimization.

On Wed, Dec 24, 2014, 2:00 PM Jaka Hudoklin notifications@github.com
wrote:

> Another alternative would be usage of fromJSON, but i don't think
> importing
> generated expressions is so contraversial.
> 
> Currently i think any solution that works (deterministically) is better
> than the current solution, and we can improve later.
> 
> It's a blocker, if i can't package nodejs packages in a sane way and if
> some core JavaScript tools like bower do not work.
> On Dec 24, 2014 1:47 PM, "Sander van der Burg" notifications@github.com
> wrote:
> 
> > @iElectric https://github.com/iElectric @offlinehacker
> > https://github.com/offlinehacker Hi, integration of the new npm2nix
> > is
> > possible, but it has one major drawback. It relies on a trick in which
> > Nix
> > expressions are generated inside a derivation that gets imported, which
> > is
> > a controversial feature. @rbvermaa https://github.com/rbvermaa for
> > example was very critical about this and I also want to avoid it if I
> > can.
> > 
> > Although the new npm2nix works fine for me, I'm not sure this issue is a
> > blocker. I have an alternative solution in mind in which I try to
> > propagate
> > the resolve dependencies ahead of time (e.g. npm2nix calculates them and
> > generates the expressions accordingly), but that generates bigger and
> > more
> > complicated Nix expressions and requires a bit of work.
> > 
> > We can also simply accept that the new npm2nix has this drawback,
> > proceed,
> > and solve this issue later.
> > 
> > I'm not sure what you think?
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/5450#issuecomment-68050278.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5450#issuecomment-68050849.
