From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Mon, 28 Dec 2015 07:45:32 +0000
Message-ID: <11865.c167506342@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-167506342
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I've forced an eval, let's see.

Current culprit are tests, they timeout now. I think https://github.com/NixOS/nixpkgs/commit/a5bc11f9eb70482daf559019f9b775c285defb63 made things worse by making `9p` really slow (that was the intention of bigger `msize`).
