From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Wed, 27 Sep 2017 09:47:49 +0000
Message-ID: <9682.c332469268@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332469268
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now I completely understand pinning. Sorry it took so long. Maybe I need to read more, maybe documentation is not up to par. I'll let you come to your own conclusion on that front.

> > 5. If you need to update one package, you must update them all.

> Not sure what exactly you mean here?

I meant that if you are dependent on channels for dependency versions (which is *not* pinning like I thought), then you would not be able to select specific package versions, so as soon as you update the channel, you end up updating all dependencies. I was confused, and conflated pinning packages (reality) with pinning channels (nonsense).

---

I suppose pinning packages is a good way to work, but I don't necessarily see it as the only way. Sure, it's more reliable, but some features can still be seen as limitations in certain context.
* You can't pick a range of usable dependency versions
    * That means you won't ever have a dependency that hasn't been tested, so that's a feature.
    * That means the user must install the specific version that you tested for your package, so that's a limitation.
        * This is probably the strong case for channels, since they foster cohesive dependency versions.

---

Pinning is a great workflow, and content-addressed packages are a *core feature* of Nix. It's not an easy workflow to jump into, though. We can make it easier.

If I want a package that is a certain *version*, I need to find out what *content-address* to get it from. 

Right now, that involves scouring Github for the *name* of a package that corresponds to the *version* I want. Let alone the fact that there are multiple nonstandard ways to do this, *I shouldn't be doing it in the first place*. I'd rather add the version string to my name search.

The version string *is there*, but it's hard to find. It's either ignored, appended to the package name with underscores instead of dots, or something else entirely. Because the version string isn't explicitly used by Nix, it isn't required, and there is no standard way to use or provide it.

All I want is a standard way for packages to provide version strings, and a standard way to reference them. That way I can search for version strings the same way I search for package names.
* That doesn't mean versions are required. If I am looking for a version, it stands to reason that that version exists in the first place. If it did not, I wouldn't be looking for it.
* That means dependency lists can specify compatible versions.

Think of it as "loose pinning". Instead of pinning a hash, you are pinning a range of hashes. For convenience, you reference the hashes using a single, list, or range of version strings. If a version string references no hashes, you know immediately. If a version string references several hashes (because an expression was updated, but the version did not change), you grab the newest hash.
* Now you get the version you wanted *right away*.
* You found the hash that you want, and now you can go right to pinning.
* There are no more extra package names. Forget about naming conflicts; we fixed those with content addressing.
