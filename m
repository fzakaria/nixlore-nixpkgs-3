From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix failing NixOS tests
Date: Thu, 10 May 2018 11:19:14 +0000
Message-ID: <40257.c388025943@nixpkgs.nixlore.dev>
In-Reply-To: <40257@nixpkgs.nixlore.dev>
References: <40257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40257#issuecomment-388025943
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Home Assistant test failure is probably due to https://github.com/home-assistant/home-assistant/issues/7133:

> Home Assistant fires a time changed event every second.
> If the system is slowed down too much, by the time we have to fire an event, it's actually already time for the next event.

Since Hydra is constantly under heavy load, this is likely to happen.
I could change the check for logged errors so that it ignores "Timer git out of sync" errors. What do you think?

I also pushed da58afdd68e87ad2cca0d510c3530accf31a98f9 so we can actually see the log.
