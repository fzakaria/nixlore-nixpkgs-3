From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] significantly reduce size of bootstrap gcc and binutils
Date: Tue, 06 Mar 2018 21:32:24 +0000
Message-ID: <36383.c370935793@nixpkgs.nixlore.dev>
In-Reply-To: <36383@nixpkgs.nixlore.dev>
References: <36383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36383#issuecomment-370935793
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curiously we don't just link libisl statically, but also a few other things like libmpc, libgmp-- currently the references from our `stdenv.cc.cc` do not mention any of them.

Perhaps the conditional should be moved higher in the code? If they're not needed normally they probably aren't needed during bootstrap... :).  At least not for gcc, which the position in the script suggests is what they're included for.

Also statically linking them during cross as well would be nice, but not sure I'd like to include fixing that in this (unless someone else has a good idea how to do it safely/properly?).
