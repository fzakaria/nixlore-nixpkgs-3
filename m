From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Sat, 29 Dec 2018 18:23:11 +0000
Message-ID: <44601.c450511016@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-450511016
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can discuss whether having function options in NixOS is a good thing all day long. But fact is, we currently do have such options, and right now they all throw an obscure error when you assign them multiple times. Because we can't just remove all those options, we need to fix this. And the best way to fix this is to have such a type as in this PR.

So I propose to add a warning such as
```nix
# Function types should only be used when it really makes sense
```

above the type and merge this PR. I've just ran into the same problem with @Jomik on IRC because of this.
