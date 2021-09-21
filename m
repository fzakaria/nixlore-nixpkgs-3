From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nobody/nogroup shouldn't be used
Date: Tue, 21 Sep 2021 12:12:04 +0000
Message-ID: <55370.c923923214@nixpkgs.nixlore.dev>
In-Reply-To: <55370@nixpkgs.nixlore.dev>
References: <55370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55370#issuecomment-923923214
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the list. After #126289 and #133166 a bunch of (old) offenders have been unmasked, so the count went up a bit.
Meanwhile some modules have been fixed, but we're still halfway through.

Most of these modules should be fixed by switching to systemd `DynamicUser`, the remaining just need to add a `users.group.something = {};`. Similarly, some setgid/setuid wrappers should simply use root.

I think we should consider adding an annoying warning (learning from my `systemd-udev-settle` experience) for programs running as nobody/nogroup. I'm not sure how to implement it, though.
