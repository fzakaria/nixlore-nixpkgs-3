From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 18:44:26 +0000
Message-ID: <45727.r150702581@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#pullrequestreview-150702581
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Strong no. I've tried to articulate where this should and shouldn't be used, I'm not sure you've even understood my points. I'll try agin

- `allowUnsupportedSystem` should never be used or used to be used.
- `allowBroken` should be used for the purposes of trying to get something to work.

That means if you see something that ought to be build but doesn't, make sure it's marked *broken* (rather than *impossible* with `meta.platforms`). If you want to try building something, make sure it's marked broken or working first rather than using `allowUnsupportedSystem`. This try-state system allows conveying information which is impossible to convey today.

- Packages should only use `enableFoo ?  !(foo.meta.available or false)` for *purely* optional dependencies that are never needed *under any situation*.

The libseccomp example is a false example because I believe libseccomp is in fact needed on Linux. If so, just that dependency edge should be modified.

------

Also, I am suspicious that @dezgeg, who frequently though not always is against support more systems / combinations of features, is also against the abstractions that make supporting more combinations tractable.
