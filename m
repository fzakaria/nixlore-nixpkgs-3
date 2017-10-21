From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modex: add modex analysis tool package
Date: Sat, 21 Oct 2017 01:54:19 +0000
Message-ID: <30571.c338356226@nixpkgs.nixlore.dev>
In-Reply-To: <30571@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571#issuecomment-338356226
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vyp, I agree that free and open are both distinct terms, and even considered separately there are multiple interpretations.  You started with the GNU interpretation of "free" above, but there are many other interpretations of "free" (most of which are less stringent than the GNU version which embodies Stallman's perspective on the matter).  You then referenced the OSI description of "open", which supplies their perspective on one aspect of that term.  

While both of these represent interesting perspectives on the matter, there is a wide range of meanings of "free" that can be applied and it's possible to find other licenses and perspectives which conflict with these two as well.  Ultimately, the term "free" can be interpreted in a number of ways (some of which are conflicting), which is why I consulted https://nixos.org/nixpkgs/manual/#sec-meta-license to determine the Nixpkgs application of the term in order to conform most closely to the interpretation most applicable to this situation.

The Nixpkg application of the term from the above reference describes "unfreeRedistributable" as "... can be redistributed in binary form. ... legal to distribute the _output_ of the derivation.".  The license expressed for modex does allow the redistribution of source code and is therefore less restrictive than unfreeRedistributable.  The primary application of the term "free" from the Nixpkg perspective appears to be the concern over violation of the copyright holder's rights if the package is distributed in source or binary form via the nix channels, and both of these appear to be allowed for the modex license.

By marking the modex package as "unfree", it also requires the user to enable unfree packages in order to install it, and I believe that gate should be reserved for controlling licenses with much more onerous restrictions than the one represented by modex.

Does this information help explain why I've classified this license in this way for the pull request?
