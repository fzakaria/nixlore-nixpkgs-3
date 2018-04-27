From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Fri, 27 Apr 2018 19:43:56 +0000
Message-ID: <39580.c385074655@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-385074655
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edolstra has talked about at various points trying to avoid non-packages on the top level, all things equal. I'm somewhat sympathetic---and while various functions are sort of ad-hoc exception, use flags would be a whole class of non-packages on the top level. Maybe we could put these all in options.*, and to a trick like we do with xorg in splice.nix so callPackage sees them?

Yeah that would probably work! We could also have each package use the "config" attribute directly. The main reason I like the original though is it's pretty straightforward for maintainers to grok how to handle the new flags (in fact many are already using them).
