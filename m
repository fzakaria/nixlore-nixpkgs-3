From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: 7.3 -> 7.4
Date: Sun, 30 Dec 2018 18:15:26 +0000
Message-ID: <53057.c450577680@nixpkgs.nixlore.dev>
In-Reply-To: <53057@nixpkgs.nixlore.dev>
References: <53057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53057#issuecomment-450577680
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current system built and booted with this, FWIW, haven't seen any new failures in deployments (but haven't done the heavier testing that might be warranted).

In an attempt to investigate the ICE w/LLVM previously encountered (reliably, on multiple machines), I rebuilt everything entirely from bootstrap binaries...  and have yet to see the error.  This is great except this was using the revision that was causing problems before-- so I'm not quite sure what to conclude. "yet" :).

@vcunat the build you linked is green-- presumably it failed previously but succeeded when a rebuild was attempted?

AFAIK our current gcc 7.3 does not randomly ICE, so sorting this out seems like a blocker (certainly without a better reason than "latest greatest" for moving to 7.4 :smile_cat: ).  Hopefully a minor issue that stems from a common source (wishful thinking perhaps, but here's hoping!).  I'll go find the exact error I ran into, do you have the one for go (linked hydra build) or others?
