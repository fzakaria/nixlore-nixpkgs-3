From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split boost into multiple packages
Date: Thu, 13 Jun 2024 14:48:41 +0000
Message-ID: <45462.c2165897082@nixpkgs.nixlore.dev>
In-Reply-To: <45462@nixpkgs.nixlore.dev>
References: <45462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45462#issuecomment-2165897082
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So these outputs would all operate in the way `dev` outputs normally do?
Not sure about using multi-outputs this way, although I suppose it saves a few instantiations.
As for the library binaries (static or shared libraries and such), I don't see how that could work in such a very-many-outputs derivation as consumed by stdenv, unless we're allowed to mix and match arbitrary outputs into package attrsets whose outputs are not just a mirror of the derivation outputs. (ie some of the flexibility discussed in https://github.com/NixOS/nix/issues/6507)
