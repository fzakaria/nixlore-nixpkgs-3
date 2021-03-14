From: "Slothoclese" <Slothoclese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvim crashes with Got X error "BadMatch (invalid parameter attributes)"
Date: Sun, 14 Mar 2021 14:31:11 +0000
Message-ID: <73174.c798917772@nixpkgs.nixlore.dev>
In-Reply-To: <73174@nixpkgs.nixlore.dev>
References: <73174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73174#issuecomment-798917772
X-GitHub-Login: Slothoclese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running into this same thing pretty reliably.  So reliably I have a suggestion for reproducing.  I have my bindkeys for changing desktops to Alt+1 to go to the left workspace and Alt+2 for the right.  I also have six desktops all in a single row.  If I open a gvim window, in desktops 2-5 (doesn't happen in the first or last desktop) then change through multiple desktops by holding down my bindkeys, gvim crashes with that error after just a few "sweeps".  I suspect it has something to do with the alt key underlining the menu items, and probably other people hit it with the default alt+ctrl+arrow keys.  It also seems to be gvim specific, I haven't noticed it with any other programs (in fact i'm not sure if nixos is the right place to post this bug, but I found my way here through googling).
