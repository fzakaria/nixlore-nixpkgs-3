From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Fri, 25 Jan 2019 02:24:55 +0000
Message-ID: <44047.c457432437@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-457432437
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr 
> I think the hook might not solve the most damaging bug (#47552) where installing through nix-env can break the whole plasma session.

That bug is caused by having plugins installed into profile paths, which get picked up by Plasma packages. I did not see anything in this pull request to address that. Could you explain how this works to solve that problem?

~The hook would solve #47552 once it is included in the Plasma packages because the `QT_PLUGIN_PATH` is prefixed with the build inputs' plugins. There would still be some corner cases, e.g.: if the user installs a Qt theme using a new Qt version and directs Plasma to load that theme, bad things would happen--but I don't see any way to solve that right now without breaking themes entirely.~

Actually, this should *already* be dealt with by having a different `$qtPluginPrefix` for each minor version--that is _why_ I added that around the time of Qt 5.9. :confused: 

@flokli 
> Especially when [looking at the history](https://github.com/NixOS/nixpkgs/search?q=wrapGappsHook&type=Commits) and how often packages somehow broken, because `wrapGAppsHook` wasn't there, I'd also favour fixing this in our version of `qt` itself, rather than in a wrapper.

My experience has been that some packages always fall outside our attempts to automate. That is also true of the hook I wrote for #54525. The burden of debugging corner cases always falls on individual maintainers; in that case, the wrapper is easier to debug than a patched Qt. I want to automate packaging as much as possible, but not at the expense of giving packagers better tools when things go wrong.
