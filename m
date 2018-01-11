From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on ARM platforms
Date: Thu, 11 Jan 2018 20:53:53 +0000
Message-ID: <33353.c357057984@nixpkgs.nixlore.dev>
In-Reply-To: <33353@nixpkgs.nixlore.dev>
References: <33353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33353#issuecomment-357057984
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Ericson2314 on the Hydra matter. If we're not going to make the cached packages easy to discover by making that cached set the default `haskellPackages` then I think much of the benefit is lost. At the very least, we should make a semi-official remark in the manual or wiki that if you want to use Haskell on `armv7l-linux`, then you should set your `haskellPackages` to the `ghc802` version, rather than expecting users just to start trying earlier versions and hope that they get lucky.

Thinking about this some more, there is also a danger that people will set an override now and then, when `armv7l-linux` catches up to the other platforms, they will not find out about it until months later.

Honestly, though, I suspect this affects so few people that it doesn't really matter in the big picture. Let's optimize for whatever is the best use of our volunteers' limited time (@peti, @dezgeg, etc.).
