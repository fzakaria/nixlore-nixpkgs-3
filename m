From: "albertov" <albertov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can no longer build GHC with Musl
Date: Sat, 16 Mar 2019 14:49:52 +0000
Message-ID: <57238.c473536946@nixpkgs.nixlore.dev>
In-Reply-To: <57238@nixpkgs.nixlore.dev>
References: <57238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57238#issuecomment-473536946
X-GitHub-Login: albertov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also mention that I managed to fix my build by overriding musl to undo the changes done in the failing commit, namely, downgrading musl from 1.1.21 to 1.1.20. with the previos musl version i can build static musl haskell exes with 19.03 and unstable. So it seems like for some reason the ghc binary needed to bootstrap the musl ghc breaks with newest musl.
