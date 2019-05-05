From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Don't warn about collisions if contents match when ignoreCollisions=true.
Date: Sun, 05 May 2019 06:44:09 +0000
Message-ID: <60365.c489396187@nixpkgs.nixlore.dev>
In-Reply-To: <60365@nixpkgs.nixlore.dev>
References: <60365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60365#issuecomment-489396187
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the current state of this PR, the behavior is very logical and consistent: checkCollisionContents determines whether an identical-content situation is deemed to be a collision, and ignoreCollisions determines whether to just warn or fail on collisions. So with checkCollisionContents=true and ignoreCollisions=true, in case of identical-content, we don't consider it a collision and therefore don't even warn.

That is indeed logical and consistent.

> The number of identical-content collisions in real NixOS configurations is so large that users are spammed with hundreds of collision errors, and real collisions are obscured (a different message doesn't help, once you get hundreds of warnings). So in the current state of NixOS, I can only see warnings about identical-content collisions as something that developers are interested in, not users. So if we have a feature to show this, I think it should be behind a flag and not the default (until the majority of identical-content collisions are resolved).

Collisions of identical files is not good either, but at least the implications aren't as bad. I agree that users preferably shouldn't see things that don't really impact them, but at the same time, hiding these type of collisions will also mean that the developers are also less likely to notice. Should we then have NixOS tests to test these don't occur? That obviously raises the question what packages to include. 

In my opinion a collision, regardless of whether the file is the same or not, is a bug, although I can imagine there are cases these are hard to prevent (Python 2 namespace packages e.g.).
