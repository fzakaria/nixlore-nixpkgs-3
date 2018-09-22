From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/installer: prevent race between parted and udev
Date: Sat, 22 Sep 2018 10:42:23 +0000
Message-ID: <47155.c423734877@nixpkgs.nixlore.dev>
In-Reply-To: <47155@nixpkgs.nixlore.dev>
References: <47155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47155#issuecomment-423734877
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also protect all calls to `mkfs/mkswap` in a similar way but I don't recall seeing these fail in our tests yet, so let's fix those failures when they happen.
