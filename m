From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distributed-process-platform: add package
Date: Sat, 08 Nov 2014 00:19:02 +0000
Message-ID: <4881.c62234812@nixpkgs.nixlore.dev>
In-Reply-To: <4881@nixpkgs.nixlore.dev>
References: <4881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4881#issuecomment-62234812
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, we usually try to avoid distributing packages that contain non-standard patches. Your expression installs a library that identifies itself as version 0.1.0, but in fact it is not! That's bound to confuse users. I'd rather see the pristine 0.1.0 version added to Nixpkgs with `hyperlinkSource = false;` set to disable the hscolour phase until the update is available from Hackage.

Also, the `Setup.hs` script looks just fine; ghc will compile that without any problems. You don't need to delete that for the build.
