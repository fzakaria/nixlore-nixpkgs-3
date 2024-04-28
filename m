From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sun, 28 Apr 2024 20:47:08 +0000
Message-ID: <49415.c2081649681@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-2081649681
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am reopening this issue to 

> The issue mentioned here is an instance of the "bug" mentioned [in #49528] (only reloading, even though a restart would be necessary).

@flokli That isn't quite correct, at least not as written.

In here, `reloading` isn't involved at all. This issue tracks the fact that even `start + stop` does not work, because the `start` can be replaced by a too-early `restart` in the presence of timers.

I am re-opening this issue because I believe we can fix this issue -- `stop` not happening at all -- more easily than #49528 ("Interactions of `restartIfChanged`, `reloadIfChanged`, `stopIfChanged`").
