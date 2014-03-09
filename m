From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: new pypi2nix implementation
Date: Sun, 09 Mar 2014 21:07:23 +0000
Message-ID: <1903.c37139615@nixpkgs.nixlore.dev>
In-Reply-To: <1903@nixpkgs.nixlore.dev>
References: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903#issuecomment-37139615
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: to exlain you better. It's actually really smart. If only name
is passed it extracts spec and alias from it. If you pass name and spec,
name is used for alias and spec is used for package search. As you can see
you can also have per environemnt specs, because that's what you need in
python.

On Sun, Mar 9, 2014 at 10:03 PM, Jaka Hudoklin jakahudoklin@gmail.comwrote:

> @garbas, i also have to implement, per package overrides, now there are
> only global, per environment overrides and this might not be enough in some
> cases.
> 
> On Sun, Mar 9, 2014 at 10:00 PM, Jaka Hudoklin jakahudoklin@gmail.comwrote:
> 
> > @garbas, in practice no, sometimes you have to override in genration
> > phase, to have everything package managed. For example in python3 you have
> > to pick unittest2py3k instead of unittest2. If i wouldn't do this, the
> > source would have to be patched later and then it would lose all the point,
> > because it's up to pypi2nix to update all the versions. There are also
> > cases where you have to inject python dependencies, because they are
> > missing. It's not perfect, but pypi2nix will handle all of this ;)
> > 
> > On Sun, Mar 9, 2014 at 9:56 PM, Jaka Hudoklin jakahudoklin@gmail.comwrote:
> > 
> > > @iElectric, it already works that way :)
> > > 
> > > On Sun, Mar 9, 2014 at 8:41 PM, Domen Kožar notifications@github.comwrote:
> > > 
> > > > Putting versions in names won't work. It kills nix ability to handle
> > > > updates. Instead I'd suggest each package has an alias if multiple packages
> > > > need to be supported. For example alias: "django_1_4"
> > > > 
> > > > —
> > > > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1903#issuecomment-37136510
> > > > .
