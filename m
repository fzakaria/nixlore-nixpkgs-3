From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Fri, 10 Apr 2020 10:12:04 +0000
Message-ID: <61923.c611970894@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-611970894
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pvgoran it actually made sense to aggregate this logic into the database-specific nixos module by then. Looking at the diff from #84146, it'll be made more explicit in the gitea module: https://github.com/NixOS/nixpkgs/pull/84146/files#diff-ca28bfecf4338f2def6526c29a1ddc36R299.

@flokli Of course it made sense. I see how it simplifies the module code. The only problem is that the functionality that I happen to use was sacrificed in the process.

> Adding all the new options, and only adding them for gitea (and for every other module using some sort of databases) probably isn't desirable. If your initial concern was not having to amend config, adding these won't help.

It's not about having to change the configuration text, it's about having to change the configuration meaning. Now I either have to change the Git URLs to use `gitea@` instead of `git@`, or change postgres' database user from `gitea` to `git`, or use the old module version, or write the user creation code myself. All of these choices have noticeable drawbacks; if I could just use a different option name while keeping the meaning of configuration, it would not be a problem.

> I propose to provide a "somewhat good default" for most users, and if you deviate from the default config, you're expected to do the setup by yourself. This descreases the possibilities for pitfalls considerably.

Well, I'd argue that using the same name for Gitea's system user and for Gitea's database user is a *poor* default. I explained the reasons for using different user names in [this comment](https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-609531363), and I think that these reasons are quite sensible.
