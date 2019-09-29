From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Sun, 29 Sep 2019 09:42:40 +0000
Message-ID: <68321.c536275083@nixpkgs.nixlore.dev>
In-Reply-To: <68321@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#issuecomment-536275083
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @zimbatm! I've done the rebase and suggested comment in my local repo, but hit a problem: @jonringer [recently upgraded](https://github.com/NixOS/nixpkgs/commit/9b092e228b2d9eab54c49685cddd6e30fde8eceb) the Python websockets from 7.x to 8.x. Sanic [requires 7.x](https://github.com/huge-success/sanic/blob/21ebf6d7772365c6e621a1c2a0729a2a9df86e8a/environment.yml#L11).

I presume this sort of issue has come up before - any advice @wd15 @FRidh?

BTW @jonringer that websockets 8.x upgrade also breaks on Darwin, since it also enables the tests but they don't work on Darwin (hit `OSError: AF_UNIX path too long`) but that's a minor detail here.
