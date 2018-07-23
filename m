From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS versioning
Date: Mon, 23 Jul 2018 07:57:56 +0000
Message-ID: <34217.c406972625@nixpkgs.nixlore.dev>
In-Reply-To: <34217@nixpkgs.nixlore.dev>
References: <34217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34217#issuecomment-406972625
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you assign ownership of the derivation to me instead?

Such a thing as "assigning ownership" does not exist. Nixpkgs is a collaborative effort and people who make changes that affect other derivations, say, because they're changing stdenv for cross-compiling and whatnot, cannot just leave other packages in a broken state and say "someone else should fix that". If you're changing stdenv or updating binutils or updating gcc, then you have to fix the fallout from your change, too. This means that derivations we keep in Nixpkgs impose a cost on the team as a whole, especially if those are complex builds that are hard to understand, debug, and maintain. Keeping ghc-7.x around in Nixpkgs is too expensive from that PoV.

If you feel strongly about ghc 7.10.3, then I'd recommend that you maintain it in a separate repo and document how people who'd like to use it can register that repo as an overlay.
