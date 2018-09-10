From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem: tarballs.nixos.org is too helpful
Date: Mon, 10 Sep 2018 03:04:51 +0000
Message-ID: <46432.c419774376@nixpkgs.nixlore.dev>
In-Reply-To: <46432@nixpkgs.nixlore.dev>
References: <46432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46432#issuecomment-419774376
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the compelling reason is in bb672805 , that upstreams sometimes change URL structures and that introduces fragility in nixpkgs -- unless the derivation is cached. I guess the issue is that it's currently hard to protect the derivation from getting gc'ed?

I'm just asking the stupid questions here, I know I'm probably missing some important point.
