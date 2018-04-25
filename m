From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: change texinfo bootstrap handling; texinfo, bash: simplify expressions
Date: Wed, 25 Apr 2018 01:36:33 +0000
Message-ID: <39457.c384133414@nixpkgs.nixlore.dev>
In-Reply-To: <39457@nixpkgs.nixlore.dev>
References: <39457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39457#issuecomment-384133414
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay to me. I assume 4.13a doesn't work with common.nix?

One concern I have with the "generic" style is that it's not always clear how to add stuff to them. For instance, what do we do when we want to add a known vulnerability or mark as broken a specific version of texinfo? I think overrideAttrs would probably work as well as adding an optional argument to common.nix but it's not exactly obvious how to do it. I had to do this with Mono recently and still not sure whether it was the right way to go about it:

https://github.com/NixOS/nixpkgs/pull/39344/files

Definitely not a reason not to merge this because it's used elsewhere - just a concern with this style.
