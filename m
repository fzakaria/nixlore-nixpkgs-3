From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipython: support python2
Date: Sun, 30 Apr 2017 19:53:08 +0000
Message-ID: <25261.c298252959@nixpkgs.nixlore.dev>
In-Reply-To: <25261@nixpkgs.nixlore.dev>
References: <25261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25261#issuecomment-298252959
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, but is there consensus that nixpkgs should drop support for a Python 2.7 version of the package as soon as upstream releases a version of the package incompatible with Python 2.7? 

Should there be consensus? In Nixpkgs it is up to the maintainers of packages and package sets to decide what happens with the code they maintain. Of course, it is a community project, and so it makes sense they take into account the feedback from the community, but in order to do so they need to first get feedback.

In this case its quite simple; as maintainer I've sent out an e-mail explaining the `ipython` situation and my intention and I didn't get any feedback. Now, though, @LnL7  and @orivej brought up the issue so there's something to take into account.

> I'd guess that quite a lot of people need IPython Notebook for Python 2.7 (maybe more than for Python 3).

That's very likely, but then they need to speak up, write expressions, and maintain them.

Now, on to the details of your current PR.

> (I prefer ipython5 to ipython_5 because it is much more common to append the major version without underscore

If you want to discuss the naming of attributes, see https://github.com/NixOS/nixpkgs/issues/17625. In `python-packages.nix` the convention is `name_X_X`. 

> and ipython to ipython_6 because there would be no ipython_6 without the need to support Python 2.7

Again, convention. Ideally, we wouldn't have multiple versions of any package in `python-packages.nix` because we do not want to risk mixing versions of packages inside a closure. Unfortunately, it sometimes happens we do need multiple versions, in which case we add an attribute for each version, and a main attribute that one can override to obtain the other version.

Of course, if you maintain the 5.x version you could choose to add `disabled = isPy3k;`, but at least the expression is there for one to override and use it.
