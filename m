From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Mon, 07 Sep 2015 05:02:04 +0000
Message-ID: <6768.c138186947@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-138186947
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, ambient capabilities were merged: https://github.com/torvalds/linux/commit/58319057b7847667f0c9585b9de0e8932b0fdb08. This makes it easy to implement a setcap wrapper; we have `pE' = pA' = pA = fP` after the wrapper sets PR_CAP_AMBIENT. So the activation script can just set the capabilities directly on the wrapper. Unfortunately, Linux 4.3 is a few months away.
