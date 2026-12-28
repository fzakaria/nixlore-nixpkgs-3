From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: change the priority of `services.nginx.checkConfig.skips` to be more likely to merge
Date: Mon, 28 Dec 2026 10:17:08 +0000
Message-ID: <608178.r6528948071@nixpkgs.nixlore.dev>
In-Reply-To: <608178@nixpkgs.nixlore.dev>
References: <608178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608178#pullrequestreview-6528948071
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think making `skips` additive by default is the sensible thing to do:

* Discarding all of the default when adding your own value is super unintuitive (as evidenced that we made the mistake from the get-go)
* If someone really wants to remove things, they can still mkForce

Please make sure to set a `defaultText` (ideally via `lib.generators.toPretty`), right now the manual claims that there's no default at all and add a note to description explaining this special behavior.
