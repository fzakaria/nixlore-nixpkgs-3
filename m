From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixing and updating shake, the haskell make-alike.
Date: Sun, 01 Feb 2015 19:34:43 +0000
Message-ID: <5843.c72379959@nixpkgs.nixlore.dev>
In-Reply-To: <5843@nixpkgs.nixlore.dev>
References: <5843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5843#issuecomment-72379959
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, this patch makes no sense to me. `gcc`/`cc` are _always_ available in build environments created by `stdenv.mkDerviation`, so I can't see how adding `gcc` to the build tools stanza could possibly make any difference. In fact, the `shake` expression in `haskell-ng` does not do that, yet `shake` works fine there.

@krisajenkins, do you remember for what reason that attribute was added?
