From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix package sets based on integer-simple
Date: Wed, 11 Jul 2018 16:36:54 +0000
Message-ID: <43367.c404234057@nixpkgs.nixlore.dev>
In-Reply-To: <43367@nixpkgs.nixlore.dev>
References: <43367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43367#issuecomment-404234057
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't be necessary. You should be able to bootstrap simple integer GHC without a GHC using GMP. I wonder if the issue is that ```integer-simple = null``` thing being applied to early?

Off-topic but this ```integer-simple``` attribute set seems like a bad idea. My impression was that you should just be able to do overrides to accomplish the same thing. Doesn't GHC give the builtin simple-integer precedence in something like this?
