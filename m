From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Change mkAliasOptionModule to use the priority for the alias
Date: Sat, 23 Feb 2019 02:52:38 +0000
Message-ID: <54528.c466609526@nixpkgs.nixlore.dev>
In-Reply-To: <54528@nixpkgs.nixlore.dev>
References: <54528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54528#issuecomment-466609526
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Thanks for doing a review of this.  You bring up some good questions.  Let me try to answer them.

> Having read the aforementioned thread I still don't understand what is going on here, wasn't it just a bug that `mkAliasOptionModule` didn't copy the priority?

Originally, the documentation for the functions in question mentioned that they don't copy the priority.  I assumed it wasn't a bug, but intentional.  In the few previous PRs I sent surrounding this issue, no one seemed to think it was a bug.

This PR changes `mkAliasOptionModule` (and `mkRenamedOptionModule`) to copy over the priority.

My assumption is that this isn't really "fixing a bug", but adding an additional feature to these functions.

I think that most people who use `mkAliasOptionModule` (and `mkRenamedOptionModule`) will want this new functionality.

> Shouldn't `mkRenamed*` do the same too?

Yes, this PR changes `mkRenamedOptionModule` to also copy over the priority.  (I guess this really should be more prominent in the title and explanation.)

> Why was that second function (`mkAliasOptionModuleWithPriority`) introduced in the first place?

`mkAliasOptionModuleWithPriority` was introduced to do the same thing as `mkAliasOptionModule`, but also additionally copy over the priority.

It makes sense to have `mkAliasOptionModuleWithPriority` if you think that `mkAliasOptionModule` shouldn't copy over the priority.  Since this PR changes `mkAliasOptionModule` to copy over the priority, then `mkAliasOptionModuleWithPriority` is no longer needed.

> Shouldn't this PR just remove all `withPriority` stuff and always propagate the priority?

Yeah, that is one option.  I'd be fine with that (since it would make the code slightly simpler), but I'm not sure why `mkAliasOptionModule` originally did not copy over the priority.  If this was just an oversight, then I imagine it wouldn't have been added to the documentation.  If it was intentional, then I didn't want to completely change it if someone was relying on that functionality.

This PR *does* change that functionality, but at least it provides a backdoor for someone to use who is depending on that functionality (by leaving the option available in `doRename`).
