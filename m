From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 13:10:15 +0000
Message-ID: <9682.c332192931@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332192931
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you are saying is that `sdl2-ttf` should be changed to be version `2.0.1`. But how did we get here in the first place? We can't specify versions for dependencies, so all the packages that already existed that depended on version `1.0.0` made `1.0.0` the default version, even though it's practically a different library from `2.0.1`. The reason `sdl2-ttf_2_0_1` exists is that *we can't specify a version for dependencies*. If we could, we would never have gotten into this mess.

We got here because when updating sdl2-ttf, someone made a new `sdl2-ttf_2_0_1` attribute instead of just using the existing `sdl2-ttf` attribute. They should have made a new `sdl2-ttf_1_0_0` attribute instead for all packages that were still using version 1.0.0.

So in a way, specifying the version number in the attribute *is* a way of specifying a version for dependencies. However, if I understand what you want correctly now, I think this distinction between the package name and the version (instead of having them together) could help in giving a guarantee that you are getting the latest available version of a package in a channel.

As in, attributes cannot do that because you have no guarantee that the default (i.e. version-less) attribute is really the latest available version (e.g. sdl2-ttf was really only 1.0.0, because imo someone didn't do it right). And names, as they are currently, cannot do that because they always have the version *in them*, so you are always forced to specify a version (or are you.. maybe there's like some 'glob' syntax or something??). So if we split the name into the 'package name' and the version, then we can just specify a package name, and then nix can look at all the available nix expressions for a particular package name and simply pick the one with the biggest version number. And that comparison that nix would do between the versions would give us this guarantee that we got the latest available version.

Is something like that what you are looking for?

> The most interesting to me was that he wanted to use an older version on purpose. Since that version has no expression, he can't, but the larger problem is that *he couldn't even try*.

Unless I'm missing something, he could though, he just didn't know about pinning.

I think the bigger issue with that though is that I don't really think 'channels' are all that useful for development environments. They're probably OK for users, but you're right channels are too limiting because you're always stuck on what's on your channel. In fact, iirc there was some talk about removing the entire concept of channels from nix, but I'm not sure if it was for the same/similar reasons (and can't find it atm unfortunately).
