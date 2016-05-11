From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsnapshot service: Avoid package rebuild, create+use /etc/rsnapshot.conf
Date: Wed, 11 May 2016 12:08:50 +0000
Message-ID: <10988.c218440481@nixpkgs.nixlore.dev>
In-Reply-To: <10988@nixpkgs.nixlore.dev>
References: <10988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10988#issuecomment-218440481
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus @oxij Sorry for the lateness on my part, have been busy with a new job :).

I've rewritten the PR into three cleanly delineated commits doing the following:
1: Change the rsnapshot module to pass the config file explicitly, avoiding the package rebuild
2: Modify the rsnapshot derivation to remove the config file argument, refactor the one-line patch to a `substituteInPlace`
3: Add a default-on option to the module that causes the `rsnapshot` pkg to be added to the system packages and the module-built rsnapshot config file to be symlinked to `/etc/rsnapshot.conf`

I feel doing it this way is probably the best solution, as the `rsnapshot` command is technically both an automated/service-usage command and a directly user-facing program. In NixOS, we explicitly pass config files for the former, but we do still build global `/etc/` files for the latter (e.g. `/etc/atoprc`).

I've defaulted the new option to enabled as it avoids confusion/surprise for new NixOS users, and it's trivial enough to disable if you want to do something non-standard. Disabling it should work fine for @oxij's use-case as I understand it.
