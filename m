From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: fix executable name
Date: Thu, 28 May 2020 07:20:49 +0000
Message-ID: <88610.c635158954@nixpkgs.nixlore.dev>
In-Reply-To: <88610@nixpkgs.nixlore.dev>
References: <88610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88610#issuecomment-635158954
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official `.app` bundles everything it needs.

However if you are after some terminal-based or plaintext-configuration-based solution, then, I think, getting LnL7/nix-darwin#79 to work is the coolest option. IIUC when I was working on it, I got stuck at the route management part, and I didn’t like how it was implemented in the Wireguard upstream script either, so I was trying to come up with an alternative solution and then gave up, because the .app appeared.

Now I think the best option would be to actually use the proper VPN api of the OS (as the WireGuard.app does), I am just not sure how to easily hook nix-darwin to it.
