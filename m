From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build package with dependency, which is not in nixpkgs.
Date: Thu, 09 Nov 2017 22:14:38 +0000
Message-ID: <31456.c343309297@nixpkgs.nixlore.dev>
In-Reply-To: <31456@nixpkgs.nixlore.dev>
References: <31456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31456#issuecomment-343309297
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest using `newScope self`, see: 

https://github.com/NixOS/nixpkgs/blob/605453c61bb6ed36ad7605ab6850dc64be031c7b/pkgs/applications/networking/instant-messengers/rambox/default.nix#L4-L9

All packages in `self`  can have each other in arguments.
