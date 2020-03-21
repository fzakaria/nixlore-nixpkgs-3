From: "rossabaker" <rossabaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: Sign In with SSO hangs on "Connecting..."
Date: Sat, 21 Mar 2020 15:55:29 +0000
Message-ID: <73532.c602063926@nixpkgs.nixlore.dev>
In-Reply-To: <73532@nixpkgs.nixlore.dev>
References: <73532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73532#issuecomment-602063926
X-GitHub-Login: rossabaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying again, on zoom 3.5.361976.0301 from nixpkgs a2e06fc3423c4be53181b15c28dfbe0bcf67dd73, I can set `embeddedBrowserForSSOLogin=false` in ~/.config/zoomus.conf and sign in through Chrome. The xdg-open dialog pops up in Chrome, but the Zoom window continues to spin on "Connecting..."

I can then kill zoom, and run `xdg-open $ZOOMMTG`, where $ZOOMMTG is the zoommtg:// URI from the "Launch Zoom" button in the browser.  

xdg-open through the browser works when following calendar invites to join meetings, but not yet on this.  But I can successfully sign in now, with those workarounds.
