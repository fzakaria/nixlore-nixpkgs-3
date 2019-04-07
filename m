From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud cannot be downgraded
Date: Sun, 07 Apr 2019 23:30:21 +0000
Message-ID: <59025.c480642184@nixpkgs.nixlore.dev>
In-Reply-To: <59025@nixpkgs.nixlore.dev>
References: <59025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59025#issuecomment-480642184
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's still somehow relevant, but leaving some thoughts here:

> Is the upgrade properly gated behind stateVersion, then? I can't find any mention of stateVersion in the module, and it looks like there is a single nextcloud package.

How'd look such an approach in your opinion? As you've already mentioned we have a single `nextcloud` package that should be sufficiently tested by the maintainers before bumping and if you follow NixOS versions, you shouldn't have any problems.

The problem with keeping older versions is that they don't have a long [maintenance schedule](https://docs.nextcloud.com/server/15/admin_manual/release_schedule.html) and we'd end up having EOLed package versions in a stable NixOS version which is especially bad for software that is usually directly accessible from the internet and only protected by a simple login form.

I guess that this is mostly related to their database migrations, however most migration tools should support some kind of rollback functionality. But as most of their issues we faced here should be fixed upstream, unfortunately I lack energy and time to dig into their codebase and fix their stuff.

> Closing as stateVersion is apparently only for when manual intervention is required for nixos-rebuild --upgrade, not when it is required for nixos-rebuild --rollback.

I'm not sure if I understand this correctly, can you elaborate a bit more?
