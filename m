From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Wed, 06 Mar 2019 13:15:14 +0000
Message-ID: <52096.c470102610@nixpkgs.nixlore.dev>
In-Reply-To: <52096@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#issuecomment-470102610
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I've based a new commit on top of yours which puts url as a nixos option, but leaves the other options as you did. I think this strikes the right balance as `services.davmail.url = "blah";` (which there is no possible default value for) requires no application specific knowledge as it will be documented in https://nixos.org/nixos/options.html. This allows most users to have *zero* knowledge of the inner workings of davmail and simply read nixos options documentation, but provides the ability for advanced users who actually want to dig into davmail documentation to do whatever they need.

https://github.com/aanderse/nixpkgs/commit/ca578813436ca223a1492dee3cad221fb95f8ab7

Does this sit well with you?
