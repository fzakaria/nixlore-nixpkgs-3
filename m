From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.appendNameservers doesn't do anything
Date: Thu, 21 May 2026 21:10:34 +0000
Message-ID: <65925.c4512801981@nixpkgs.nixlore.dev>
In-Reply-To: <65925@nixpkgs.nixlore.dev>
References: <65925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65925#issuecomment-4512801981
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm what @skttlock reported. (This is independent of `services.avahi.enable`)

What I also noticed is that the `resolvconf` oneshot service writes what `resolvconf -l` returns to `/etc/resolv.conf`. So this might have been the actual issue: a race condition between the oneshot service and NetworkManager executing the dispatcher script *or* rather the oneshot service getting triggered after the dispatcher script?

Regardless what might have caused this, it now works as expected so I will go ahead and close the issue in a few days, if nobody objects. 🙂
