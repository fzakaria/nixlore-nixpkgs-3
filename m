From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added drive package
Date: Tue, 16 Jun 2015 04:03:24 +0000
Message-ID: <8350.c112278382@nixpkgs.nixlore.dev>
In-Reply-To: <8350@nixpkgs.nixlore.dev>
References: <8350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8350#issuecomment-112278382
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a whole load of go build infrastructure in `goPackages`. I wouldn't base your new expression off of packer, which I suspect was written before `goPackages` or perhaps @cstrahan wasn't aware of it when he did it. Seems like it would simplify your stuff significantly to just use `buildGoPackage` and the prepackaged dependencies (which you may need to add to, but then other people can use them too)
