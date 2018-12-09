From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Sun, 09 Dec 2018 22:55:39 +0000
Message-ID: <51797.r182997443@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#pullrequestreview-182997443
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your PR. I appreciate your desire and willingness to improve nixpkgs. However, this part of the code is quite sensitive because it is part of many code paths, as also witnessed by its history.
Below are my thoughts about this change. I might have missed something, so please do respond if you find something wrong about my argumentation. I like to learn :)

This change breaks (unwritten?) rules about purity, breaking the purity of pinned projects, which I consider bad as a new default and worse as the only behavior.

Overlay functionality is hard to get right. In my understanding, to implement this for NixOS it will require (lazily) evaluating the configuration twice. One pass to determine `lib` with the built-in `../lib` and once more with the new `lib`. I'm skeptical about the cost vs benefit here, but I can be convinced with a PR and benchmark. One cost is that some code will have to work for both versions of `lib`.

I am also concerned about the complexity caused by having another code path to override `lib`. It can already be done from within an overlay, so the differences between the two approaches will have to be explained and kept in mind when making further improvements to NixOS/Nixpkgs top-level glue.

I am not quite convinced of the benefits of this feature yet. The use cases I can think of for overriding `lib` are either modifications or additions.
Modifying the behavior of `lib` is probably not a good idea because a lot of code depends on the current behavior. So all other modifications should be bugfixes, which are best resolved by PR or patch. New behaviors should be new functions - additions.
Additions are new and therefore under your control, so I don't see why they need to be in `lib`. In fact, if you're not qualifying your names with some specific prefix, your addition may in the future collide with an upstream addition.
So why not put an attrset of your own in a regular overlay, or just import a certain file where you need it?
