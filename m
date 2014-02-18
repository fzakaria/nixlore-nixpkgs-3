From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Added makeSymlinks function
Date: Tue, 18 Feb 2014 18:25:48 +0000
Message-ID: <1772.c35416140@nixpkgs.nixlore.dev>
In-Reply-To: <1772@nixpkgs.nixlore.dev>
References: <1772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1772#issuecomment-35416140
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And buildEnv also can't be used because it only merges all the files in
output of derivation and well if you use writeText then there are no files
just the derivation "file". I think my or similar implementation should be
used, because it can be reused in many different places.

On Tue, Feb 18, 2014 at 7:18 PM, Jaka Hudoklin jakahudoklin@gmail.comwrote:

> Btw linkFarm is not used anywhere(at least not in main nix projects, ido
> not know for disnix), prove me wrong?
> 
> On Tue, Feb 18, 2014 at 7:12 PM, Jaka Hudoklin jakahudoklin@gmail.comwrote:
> 
> > Can't all these implementation get merged, it's getting even more
> > confusing? I could use linkFarm, but i can't simply pass in derivations,
> > because linkFarm expects attrset list `{ name="name";
> > path="/nix/store...";}` and well derivations does not have path attribute.
> > I just wanted to generalize things a little bit.
> > 
> > On Tue, Feb 18, 2014 at 6:23 PM, Peter Simons notifications@github.comwrote:
> > 
> > > We have buildEnv, linkFarm in pkgs/build-support/trivial-builders.nix,
> > > and xorg.lnDir, all of which seem to do roughly the same thing, i.e.
> > > create a symlinked copy of some other place. Don't these tools suffice for
> > > your purposes?
> > > 
> > > ## 
> > > 
> > > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1772#issuecomment-35409105
> > > .
