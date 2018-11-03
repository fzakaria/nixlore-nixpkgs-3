From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sat, 03 Nov 2018 18:51:55 +0000
Message-ID: <49415.c435612060@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-435612060
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, it really seems to be a race condition in there.

If I set `OnUnitInactiveSec = "500ms"`, I can reproduce the issue super quickly, with `OnUnitInactiveSec = "3s"` not at all.

This doesn't seem like a great solution though, magic sleeps will start breaking when other participants in the race are slower some day.
