From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Sun, 02 Oct 2016 09:02:38 +0000
Message-ID: <18660.c250961387@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-250961387
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, fixed; I was going to bed around this time and was sleepy -- sorry! Disclosure: personally I have urges to just merge this because IMO it's better to have a sane `overrideDerivation` even at a performance cost. However, others may not be so passionate about it, so we need numbers to present.

Also notice that there're very few `overrideDerivation` calls in nixpkgs and it's generally considered slow, so I don't think performance penalty of _actual_ `overrideAttrs` calls need to be measured (I don't think it has much more impact that just a `callPackage` from what I see) -- rather we are interested only in added overhead for `makeOverridable`.
