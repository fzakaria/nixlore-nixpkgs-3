From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch doesn't notice changes to other arguments
Date: Sat, 09 Feb 2019 08:31:40 +0000
Message-ID: <48567.c462025480@nixpkgs.nixlore.dev>
In-Reply-To: <48567@nixpkgs.nixlore.dev>
References: <48567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48567#issuecomment-462025480
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's one of the points being a fixed-output derivation.  You can e.g. change the URL where it fetches from or the original URL may change contents in a way that gets normalized away &ndash; all that without causing any rebuilds and still succeeding if retried.  I can't see how your "straightforward" way would work, unless you specified two hashes and thus make this IMHO more difficult to maintain.

EDIT: I mean, feel free to propose something better in more detail &ndash; I just can't see it.  Well, I can probably imagine with [intensional store](https://github.com/NixOS/rfcs/pull/17), but that's a bit longer way off.
