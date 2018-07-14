From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Sat, 14 Jul 2018 12:34:33 +0000
Message-ID: <36842.c405021009@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-405021009
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau In these replies he hasn't said package tests are bad or undesirable, and provided feedback on ways to approach it which would be acceptable.

from https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373708931: 

> Duplicating the VM testing infrastructure in a crappy language (bash) that's significantly worse to maintain or write correct code in than Perl doesn't seem like a good idea to me. 

Don't duplicate the functionality, especially in a pretty crappy language

> Package tests should be kept close to the Nix expression for the package. 

put the tests near the package


from https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373709763:

> Closing this because having two testing infrastructures that do almost exactly the same thing but without sharing any code is really not something we should do.

make sure the package tests are differentiated enough that they're not a VM test in ad-hoc bash clothes
