From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc: fix on darwin
Date: Wed, 09 Aug 2017 06:47:12 +0000
Message-ID: <28056.c321168443@nixpkgs.nixlore.dev>
In-Reply-To: <28056@nixpkgs.nixlore.dev>
References: <28056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28056#issuecomment-321168443
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's caused by `with stdenv.lib.platforms; darwin` because a darwin variable is already in scope.
