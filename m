From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Don't warn about collisions if contents match when ignoreCollisions=true.
Date: Sun, 28 Apr 2019 19:41:30 +0000
Message-ID: <60365.c487409427@nixpkgs.nixlore.dev>
In-Reply-To: <60365@nixpkgs.nixlore.dev>
References: <60365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60365#issuecomment-487409427
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed that line to
`if (!$checkCollisionContents || !checkCollision($oldTarget, $target)) {`
and then refactored that section to be (hopefully) nicer, and should be completely equivalent.
