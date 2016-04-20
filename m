From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Wed, 20 Apr 2016 06:11:45 +0000
Message-ID: <14634.c212276320@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-212276320
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benthor do you have more you can show? Did it fail during building, or during testing?

Tornado imports `select`, and uses `hasattr` do determine whether `epoll` exists or `kqueue`. 
https://github.com/tornadoweb/tornado/blob/v4.2.1/tornado/ioloop.py#L237

Apparently that succeeds, so it imports code from Tornado's kqueue module, where it checks again whether `kqueue` is available, but now it fails
https://github.com/tornadoweb/tornado/blob/v4.2.1/tornado/platform/kqueue.py#L23

Note that it is possible that, based on what you showed, it went straight to the second part instead of the first part. If that's the case I'm pretty sure it failed for @benthor in the check phase.
