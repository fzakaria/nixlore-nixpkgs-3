From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clamav privatetmp
Date: Sun, 31 Dec 2017 15:49:56 +0000
Message-ID: <33228.c354610800@nixpkgs.nixlore.dev>
In-Reply-To: <33228@nixpkgs.nixlore.dev>
References: <33228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33228#issuecomment-354610800
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming using `systemd.services.*.serviceConfig.PrivateTmp` is a bad idea, as it makes the configuration depend on internals of modules.

As for clamd being a juicy target, I completely agree with you. Had there been an actually strong protection of the filesystem, I wouldn't even have considered this. But protecting only `/tmp` means a whole lot of the filesystem is exposed, so I'm a bit doubtful this has a real use.

Then, your comment made me notice the `JoinsNamespaceOf` parameter, so I guess I can get `clamsmtp` work otherwise. That said, eg. `clamdscan /tmp/foo` won't work, which is surprising to beginners (TBH, it took me an hour with help from #clamav to understand why `clamscan` worked but not `clamdscan`, not counting the time I spent debugging before this: `/tmp` is a logical place to put test files), so I'm leaving this open so that if it's merged at least an option will be put forward in the documentation and people have a chance to more easily get what's going on. :)
