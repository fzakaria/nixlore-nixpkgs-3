From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: init at 3.4
Date: Fri, 27 Jul 2018 21:22:48 +0000
Message-ID: <44017.c408542073@nixpkgs.nixlore.dev>
In-Reply-To: <44017@nixpkgs.nixlore.dev>
References: <44017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44017#issuecomment-408542073
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From there, we could either add both versions to all-packages.nix. Or we could just add the version with Qt turned on, and leave the knob there for people to override it?

I prefer to have only one version with Qt turned on. 

I think you shouldn't put the option into nixpkgs unless it is going to be used somewhere in nixpkgs. Someone who wants to reduce the size and use Qt, can fairly easily do it themselves.

> By the way, with or without Qt, this might build on darwin (at least according to upstream).
But I don't have a darwin box, and am totally unfamiliar with packaging for darwin, so I marked it as linux only atm.

If you think it might build on Darwin, change the platforms to "unix" and we'll see if OfBorg builds it!
