From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warn differently about collisions of identical paths
Date: Sat, 02 Jun 2018 18:36:25 +0000
Message-ID: <41144.c394107572@nixpkgs.nixlore.dev>
In-Reply-To: <41144@nixpkgs.nixlore.dev>
References: <41144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41144#issuecomment-394107572
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I correct that collisions of identical files will now always be printed, and collisions of other files conditionally? That seems a bit weird.

I don't _think_ so, but it's definitely worth talking through before biting off the mass-rebuild:

if we're in the `$ignoreCollisions == true` case (1st of the three clauses), then we'll always print *something* -- we just vary the message based on whether the paths are identical.

if we're in the `$ignoreCollisions == false` case (2nd and 3rd clauses), then we're only silent if the paths are identical (i.e. `checkCollision()` returns `1` / `true`).  Otherwise, we `die`.  (Well, actually, we unconditionally `die` if `$checkCollisionContents == false`.)

I think that's all okay ... ?
