From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Static linking haskell binaries?
Date: Sun, 22 Feb 2015 19:18:23 +0000
Message-ID: <6399.c75452102@nixpkgs.nixlore.dev>
In-Reply-To: <6399@nixpkgs.nixlore.dev>
References: <6399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6399#issuecomment-75452102
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can re-produce the problem, but I'm not sure what's causing it. If I had to guess, then my money would be on https://github.com/NixOS/nixpkgs/commit/db4cb021c024b65c08a3791edf2d4c613e8d44d8#diff-398fce2e9f7a8a55bb55ff6988d6aa08L21, which removed the `DYNAMIC_BY_DEFAULT = NO` setting from the compiler configuration. 

@joelteon, just out of curiosity, is there any particular reason why you've made that change? Is it required to build on Darwin?
