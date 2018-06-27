From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib, nixos: fix module aliases in presence of defaults
Date: Wed, 27 Jun 2018 09:14:47 +0000
Message-ID: <40418.c400602143@nixpkgs.nixlore.dev>
In-Reply-To: <40418@nixpkgs.nixlore.dev>
References: <40418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40418#issuecomment-400602143
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand correctly that `mkRenamedOptionModule` mentioned in @nbp's objection is simply no longer included?

No. The core of `mkRenamedOptionModule` is `doRename`, so @nbp's philosophic objection to my example in the commit message still stands.

However, it is just a contrived example.

It makes total sense in `rspamd` case where `services.rspamd.bindSocket` became `services.rspamd.workers.normal.bindSockets` and the latter suboption (`normal.bindSockets`) is an option in the submodule of `services.rspamd.workers` with `normal` being introduced in a default value. It makes total sense from the perspective of semantics of `rspamd` declarative configuration.

Meanwhile, `master`'s implementation is clearly buggy because it doesn't do "option aliasing" ("set x when y is set") but something strangely different. In `rspamd`'s case, for instance, it always overrides the thing in the submodule even if the alias is never used.

In any case, all this really changes is

`x // setAttrByPath to (mkAliasDefinitions (getAttrFromPath from options))`

to

`mkMerge [ x (mkAliasAndWrapDefinitions (setAttrByPath to) fromOpt) ]`

and some `let`s and indent.
