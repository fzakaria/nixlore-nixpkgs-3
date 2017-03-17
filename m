From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: how to mkDerivation with no srcs
Date: Fri, 17 Mar 2017 08:25:43 +0000
Message-ID: <23971.c287295002@nixpkgs.nixlore.dev>
In-Reply-To: <23971@nixpkgs.nixlore.dev>
References: <23971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23971#issuecomment-287295002
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this rather belongs into the general part describing phases, as one may want to disable others as well.  [There is hint](http://nixos.org/nixpkgs/manual/#sec-stdenv-phases) that you can override whole phases, so I imagine we might add that it's often useful to disable individual phases by `namePhase = "true";` and add a note that `preName` and `postName` are also skipped in that case (or if you override whole phase).  What do you think?
