From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A declarative secure-by-default headless weechat
Date: Tue, 21 Apr 2020 13:30:05 +0000
Message-ID: <85080.c617180824@nixpkgs.nixlore.dev>
In-Reply-To: <85080@nixpkgs.nixlore.dev>
References: <85080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85080#issuecomment-617180824
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've used a declaratively-configured weechat in the past, it wasn't that fun.

@tilpner , I'm glad you've tried this and have shared your experience and code. Thanks!

> It's designed to have settings changed interactively, and forcing a rebuild every time you join a new channel is annoying (for per-buffer settings).

Once https://github.com/weechat/weechat/issues/1476 is merged, weechat will reload on SIGHUP, and thus config changes can easily be enacted in Weechat via the usual NixOS/systemd workflow. This will work well for many settings, but won't be perfect. For example, I expect changing autojoin settings and issuing /reload doesn't trigger a join.

Ad-hoc joins (via `/join`) will continue to work.

> Perhaps it gets more ergonomic if you keep it partially mutable (at least for buffer notification settings).

Can you explain a bit more why buffer notification settings would particularly benefit from being mutable?

One of the difficulties with part-mutability is the config is read-only. An immutable config comes with benefits and costs. `services.weechat-headless` will be more suited to those who prefer immutable config.

> The following two files are the config I no longer use, scavenge whatever you consider helpful (they are MIT-licensed).

Those look great! They're what I meant by "Write a function to convert a Nix attrset into the ini-like format that Weechat expects.". Thanks for that.
