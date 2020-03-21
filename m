From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sat, 21 Mar 2020 01:18:25 +0000
Message-ID: <49415.c601972512@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-601972512
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriel439 Great investigation!

Restarting makes sense to me.

But would we not also have to do `stop` after `daemon-reload`?

My understanding is that `stop` is done to get rid of services that were deleted from the configuration. In the current racy setting, it can happen that you remove `a.service`, `stop` happens, something restarts `a.service`, and then `daemon-reload` and `start` happen, so the old service is still running. Even when changing the last `start` to `restart`, it would still be running.

So it seems that the "real" stop can only be after `daemon-reload`.
