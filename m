From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: remove node packages
Date: Fri, 08 Apr 2016 14:13:49 +0000
Message-ID: <14532.c207447298@nixpkgs.nixlore.dev>
In-Reply-To: <14532@nixpkgs.nixlore.dev>
References: <14532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14532#issuecomment-207447298
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

We should take the same approach as ruby where default patches are provided for common packages, mostly for adding the missing buildInputs.

Then developers use npm2nix (bundix with ruby) to generate the dependency list for each program that is going to be added to nixpkgs (or their own programs). Each program has their own dependency set but that's fine. Building a single plane of all the node packages, all working together is not a tenable solution as it's exponential in complexity and probably even not possible.

Note that if each npm package is in it's own derivation then it's still possible to share code between projects even if the dependency set is declared independently. Hopefully in the future we will have some tool that is capable to run over all of our node projects and tries to nudge versions together to reduce the overall closure size.
