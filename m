From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 59f6aec0b -> 53d29f9
Date: Sun, 27 Nov 2016 12:21:21 +0000
Message-ID: <20744.c263119297@nixpkgs.nixlore.dev>
In-Reply-To: <20744@nixpkgs.nixlore.dev>
References: <20744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20744#issuecomment-263119297
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I have squashed the commits, sorry if that confuses the process.

Anyways, I noticed there is still an issue with the python version that I am having trouble fixing.
When using the batch mode, autorandr tryies to figure out its own binary [1], which fails if called from udev or systemd. 
If someone has a good idea on how to patch / fix that, I'd be glad to hear it.

[1] https://github.com/phillipberndt/autorandr/blob/master/autorandr.py#L791
