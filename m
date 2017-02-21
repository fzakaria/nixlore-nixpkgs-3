From: "tosky" <tosky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 Doesn't Exist
Date: Tue, 21 Feb 2017 20:38:28 +0000
Message-ID: <23041.c281472738@nixpkgs.nixlore.dev>
In-Reply-To: <23041@nixpkgs.nixlore.dev>
References: <23041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23041#issuecomment-281472738
X-GitHub-Login: tosky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tuesday, 21 February 2017 11:25:07 CET Thomas Tuegel wrote:
> > Packages and git are different: you don't have translations apart from
> > Frameworks.
> That is irrelevant to our testing process.
Sometimes there are issues related with translations (one was fixed for Plasma 
5.9.1, for example), but ok, others can test this.

> 
> > Also, for naming, please please really switch to the non-versioned
> > namespace if you use kde.
> So I understand correctly, would you be happy if we just replaced every
> occurrence of the string `kde5` with the string `kde`?
> > People are confused by that and try to find a non-existing kde5.
> 
> When I originally added the KDE Frameworks, the KDE Plasma 5, and the KDE
> Applications packages, tried to have "kde.frameworks5" and "kde.plasma5",
> and our users complained, "Why don't we have KDE 5 yet? Where is KDE 5? How
> do I install KDE 5?"
> 
> Let me politely submit to you that there is a branding problem here, and
> it's not on our end.

People can't find KDE5 because, again, KDE5 does not exists. If they are 
looking for the desktop, it's Plasma. And let me politely remind you that 
distributions should help us in this. Basically all the other distributions 
changed the terminology.


> > kde.frameworks5, kde.plasma5 and kde.applications (unversioned, it's mixed
> > content)
> Mixed content? What is mixed with what? I know you can't mean it's a mix of
> KDE 4 and 5 components, because KDE 5 doesn't exist. I am confused.

I never said this. What I mean is that KDE Applications (which you knows as 
you follow the releases) contains both applications that uses kdelibs4 
libraries and applications ported to Frameworks 5 libraries. This will be the 
case for the next 8 months. So it does not make sense to have 
kde5.applications which contains (if I understand it correctly) all the 
content of KDE Applications. Again, what happens with applications not part of 
KDE Applications, like Kile, KMyMoney, Choqok, Krita?

> > is fine though; same for the rest of applications ("KDE Applications" is a
> > well defined released product, which does not include stuff like Kile,
> > KMyMoney etc, which have their own independent schedule; I hope that they
> > are handled in a separate namespace).
> What you are talking about are not the package names. The package names are
> exactly the same as upstream: "konsole-5.8.3" and so on. What you are
> complaining about is our choice of variable identifiers in the Nixpkgs
> library. I have to ask, would you make the same complaint about our choice
> of filenames in the Nixpkgs source code? If so, why? and if not, why is
> this different?

Again, are those variable identifiers visible to the users? Then they are not 
different from, say, groups of packages in Fedora, or meta-packages in Debian-
based distributions (where they all managed to get way with KDE5). If this is 
the case I would say that having users seeing something called "kde5" is 
definitely confusing and it does not help when people come to our channels for 
questions, for example.

> 
> As indicated before, the hierarchy of identifiers is used to ensure that
> packages are always built with consistent dependencies, so there is a
> technical reason this is done. But, if you told me there was a trademark
> issue with our variable names, that would be a different story.

I'm not sure why this continue reference to the trademark (which could be 
indeed an issue, but I think we can settle without going there). Again, if 
this is user visible string related to "kde5", please replace it with 
something else, and I'm sure that it is totally possible.

-- 
Luigi
