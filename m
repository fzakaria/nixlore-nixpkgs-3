From: "ConnorNovak" <ConnorNovak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: Sign In with SSO hangs on "Connecting..."
Date: Wed, 01 Apr 2020 15:50:07 +0000
Message-ID: <73532.c607331207@nixpkgs.nixlore.dev>
In-Reply-To: <73532@nixpkgs.nixlore.dev>
References: <73532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73532#issuecomment-607331207
X-GitHub-Login: ConnorNovak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this same issue:
- Ubuntu 16.04
- Latest Zoom .deb file for Ubuntu (as of 2020-04-01)
When I tried to sign in with SSO, Zoom window would switch to "Connecting" and open a new window with a long random alphanumeric key printed in it, but hang there.
**Solution:**
Set `embeddedBrowserForSSOLogin` in ~/.config/zoomus.conf to false. Able to log in with SSO.
