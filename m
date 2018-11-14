From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Wed, 14 Nov 2018 08:26:50 +0000
Message-ID: <49228.c438578131@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-438578131
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Thank you for the comment! I've put it on one line, as it didn't really deserve multiple lines anyway.

As for MDA support, [there already is](https://github.com/rss2email/rss2email/blob/master/r2e.1#L229-L247), but there hasn't been a release for a few years and we didn't find time to review enough the changes since last release to trigger one yet. In the meantime, OpenSMTPD makes for something much more lightweight than postfix :)

@Infinisil I've rebased, fixed @oxij's concern, and added `passthru.tests` to `rss2email`, as its RFC has been merged since. If there are no remaining concerns would it be possible to merge before the next merge conflict on `uid`? :)
For `DynamicUser`, the problem stems from our current `nscd`/`systemd` setup that is broken, it looks like it'll be possible to switch to `DynamicUser` when it'll be fixed: `systemd` is able to migrate the directory seamlessly when moving from `User=` to `DynamicUser=` (but not the other way around, so it'll require a `stateVersion` barrier).
