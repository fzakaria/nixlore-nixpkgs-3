From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to define the broadcast address for statically configured interfaces
Date: Sun, 28 Jan 2018 13:00:10 +0000
Message-ID: <34026.c361061257@nixpkgs.nixlore.dev>
In-Reply-To: <34026@nixpkgs.nixlore.dev>
References: <34026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34026#issuecomment-361061257
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding something like `${optionalString (i.broadcast != null) "brd ${i.broadcast}"}` to the `ip add addr` string in the scripted network task is simple enough, I'm just unsure if it's the right thing to do as I feel like it really ought to be computed correctly from the address and prefix, which it appears to be on my system (despite ip/ifconfig claiming 0.0.0.0)

I'll try to find someone with NixOS network stack experience to take a look...
