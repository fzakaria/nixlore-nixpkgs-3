From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Thu, 02 Aug 2018 17:30:25 +0000
Message-ID: <41029.c410006376@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-410006376
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've change my mine on this one. IMO the rule should be-

1. If your package set uses recurseIntoAttrs, then you MUST prefix each package name with the language.
2. If your package set does not use recurseIntoAttrs, you can choose to prefix or not. 

Haskell doesn't use recurseIntoAttrs so this seems fine.
