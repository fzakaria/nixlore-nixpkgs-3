From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: Declarative networkmanager
Date: Wed, 13 Jan 2016 23:08:29 +0000
Message-ID: <12307.c171466774@nixpkgs.nixlore.dev>
In-Reply-To: <12307@nixpkgs.nixlore.dev>
References: <12307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12307#issuecomment-171466774
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that the encrypt primop will generate a different string at each evaluation time because every time a new nonce is chosen. This is unfortunate but probably necessary.
We could set the nonce as a possible third argument but then we'd have to be sure to use a different nonce at all cases (user-wise). Still thinking at ways how this nonce can somehow be 'cached' (somehow by location).
Anyway, like this we have to be sure to only use lightweight derivations that depend on passwords - which should normally be the case.
