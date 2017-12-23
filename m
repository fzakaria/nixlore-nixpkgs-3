From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: 5.2.2 -> 5.2.4
Date: Sat, 23 Dec 2017 02:45:29 +0000
Message-ID: <32983.c353702494@nixpkgs.nixlore.dev>
In-Reply-To: <32983@nixpkgs.nixlore.dev>
References: <32983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32983#issuecomment-353702494
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej Of course you're right, missed them :blush: Tests also showed I forgot to update the `sha256sum` of `virtualBoxGuestAdditions`, which is now fixed.

The tests seemed to `mknod /dev/vda1`, which already existed, so the tests failed (and most likely did before, too). This is fixed, too.

I have no idea why @GrahamcOfBorg complains about xen here, maybe @grahamc has an idea?
