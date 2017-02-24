From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New NixOS services not starting until a second switch in EC2 image
Date: Fri, 24 Feb 2017 07:31:38 +0000
Message-ID: <23121.c282224026@nixpkgs.nixlore.dev>
In-Reply-To: <23121@nixpkgs.nixlore.dev>
References: <23121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23121#issuecomment-282224026
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm struggling to understand how `switch-to-configuration.pl` is supposed to start brand new services, in general. I must be missing something because we all know it works fine most of the time, but here's my understanding of the relevant parts of `switch-to-configuration.pl`:

1. List units in current system (so actual /etc)
2. Iterate over units in step 1, compare them against the system we're about to activate (`$out/etc`) and apply logic to figure out if they should be started, restarted, reloaded, skipped, stopped, etc.
3. Activate the new system
4. Run `systemctl daemon-reload` to tell it to reload its unit files
5. Start/restart/reload/etc. the units we computed in step 2
6. List units in current system again
7. Check that they started, possibly call them "new", etc.

What has me stumped is how brand new services are ever started. The iteration in step 2 runs over _pre-existing_ units, so when I enable `httpd.service` for the first time, it won't show up in that loop. As a result, it won't ever get added to `unitsToStart`, and thus doesn't get started.

What am I missing? How do services get started for the first time ever? The `@new` variable looked promising until I noticed it's only computed after we actually start the new units we've decided are worthy of starting. All the reload/restart logic makes sense to me, but the only place `unitsToStart` gets manipulated is inside the loop that never covers the brand new unit.
