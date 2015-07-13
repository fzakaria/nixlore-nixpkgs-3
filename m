From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Mon, 13 Jul 2015 17:25:28 +0000
Message-ID: <8800.c120998906@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-120998906
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks for the initial work! They seem to have combined the nw binary and package.nw already into the Popcorn-Time binary. The default nw binary does not work on NixOS, so that's why it fails to run :'(.

Splitting the `Popcorn-Time` binary into its original `nw` and `package.nw` would be one possiblity. I just don't know at what exact byte to split them (how big is the `nw` that popcorntime used?).

Another possiblity is using the source-based variant of this package (https://github.com/bobvanderlinden/nixpkgs/tree/popcorntime-source) and use that to create package.nw.
