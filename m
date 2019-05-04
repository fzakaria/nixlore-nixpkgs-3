From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Don't warn about collisions if contents match when ignoreCollisions=true.
Date: Sat, 04 May 2019 20:01:46 +0000
Message-ID: <60365.c489361035@nixpkgs.nixlore.dev>
In-Reply-To: <60365@nixpkgs.nixlore.dev>
References: <60365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60365#issuecomment-489361035
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should warn, but differently. See #41144.

With the current state of this PR, the behavior is very logical and consistent: `checkCollisionContents` determines whether an identical-content situation is deemed to be a collision, and `ignoreCollisions`  determines whether to just warn or fail on collisions. So with `checkCollisionContents=true` and `ignoreCollisions=true`, in case of identical-content, we don't consider it a collision and therefore don't even warn.

The number of identical-content collisions in real NixOS configurations is so large that users are spammed with hundreds of collision errors, and real collisions are obscured (a different message doesn't help, once you get hundreds of warnings). So in the current state of NixOS, I can only see warnings about identical-content collisions as something that developers are interested in, not users. So if we have a feature to show this, I think it should be behind a flag and not the default (until the majority of identical-content collisions are resolved).
