From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Mon, 29 Aug 2016 17:56:04 +0000
Message-ID: <17886.c243201374@nixpkgs.nixlore.dev>
In-Reply-To: <17886@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-243201374
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But isn't it confusing that a "set" attribute is named *Flags when we have many other *Flags attributes that cannot reasonably be sets?

They can already be either strings or lists depending on the *Flags.  I don't see why adding another kind of *Flags increases confusion.  If you grep for usage examples of `cmakeFlags` in nixpkgs you will see sets, and you get an error if you accidentally use a list or string.

I can live with another name, however `cmakeCacheVariables` seems a bit cumbersome to write.
