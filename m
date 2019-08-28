From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Wed, 28 Aug 2019 11:30:19 +0000
Message-ID: <17126.c525703370@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-525703370
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I'm not in favour of information hiding in general. However:

> Suggestions on showing unfree packages in searches by default are consistently disliked by some  core devs

> Nixpkgs is intended as a free software distribution, so it should not promote the availability of unfree packages.

> The project's view about unfree software is known. We shouldn't promote unfree software.

> I like my solution less, because this heavily depends on what do we consider "promotion"

I think it would be good to clarify this. If a user asks for a specific package, then they must already know about it; so does it count as "promotion" to acknowledge its existence? I think there are two use cases of package search that should be distinguished:

1) I want to learn about what packages are available to do a task:
```
$ nix search play music
...
```
2) I want to install a particular package, and I want to see its attribute name and version:
```
$ nix search spotify
...
```

Of course, we can't know what the user is trying to do. But if we choose to, we can make a best effort guess. I suggest the following compromise behaviour when search for unfree packages has not been explicitly enabled or disabled:

* Don't search unfree package descriptions or other meta
* Only search unfree names and attribute names
* Only return matches with reasonable word boundaries

With rules like these, a search for `play music` or `spot` would not return `spotify`, but `spotify` could. A search for `lime` or `text editor` would not return `sublime3`, but `sublime` could.

(The obvious UX disadvantage is that the search behaviour is unusual, potentially confusing, and inconsistent between free and unfree packages.)

These matching rules could also be combined with something like https://github.com/NixOS/nixpkgs/pull/5628#issuecomment-69469083, if we still don't want to display the results by default.

Also, I'm sure this must have been discussed before, but the current behaviour also has the problem that it actually _encourages_ users to set `allowUnfree` so that they don't miss any packages. It might be better to have e.g. `searchUnfree` so that users don't have to do that.
