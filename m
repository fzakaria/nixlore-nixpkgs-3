From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Fri, 17 Aug 2018 21:34:24 +0000
Message-ID: <44601.c413994106@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-413994106
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably would, and I think this change can basically be isolated within the module, but there are some things to think about. I guess this is the only way you can make better error messages work (because you can throw an error based on `passthru.versionCheck`), but I somewhat hate bloating up the module system (and manual) with options like this if possible. And frankly I'm just not as sympathetic as other people are to concerns about "user experience for error messages" for things like this, because our user experience is _simply godawful already_ and this, among a million trillion other things, is just a drop in an (ever increasing) bucket and relatively easily explained, at that (you'll spend 500x times longer just explaining the poor, conflicting UX of `nix-*` binaries themselves, not to mention things that are trivial in other distros like "disk encryption setup"). Modularity is arguably a problem, but the module system has massive problems, including being "non modular" to begin with; good luck starting *two* instances of Postgres, for instance.

To be clear I'm not, like, put off by that position -- I just do not find it convincing. (It was already bad, the current `selectionFunction` design I had just doesn't make it worse in any meaningful dimension, and improves it in several). But I would be willing to make the change if it seems to work out OK, because _anything_ is an improvement over what we have, and I'm not exactly married to `selectorFunction`

I don't think the ability to specify per-plugin options is super useful _right now_, but maybe in the future some other code could make use of it. It might be most useful for overrides (i.e. "I want to apply this patch to my Postgis plugin"), but probably not for most configuration ("I need to set `shared_preload_libraries` in `postgresql.conf`").
