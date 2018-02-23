From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Check config syntax validity with `nginx -t` in preStart
Date: Fri, 23 Feb 2018 13:39:12 +0000
Message-ID: <24664.c368011271@nixpkgs.nixlore.dev>
In-Reply-To: <24664@nixpkgs.nixlore.dev>
References: <24664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24664#issuecomment-368011271
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Agreed -- I think both are useful. The `preStart` check so that you see if something is wrong if you `systemctl start` something manually, or somehow configured nginx to load a config file not controlled by nix, and also so that commands like `nixops` deploy fail loudly (because it doesn't return before `preStart` is over).

I think we should open another issue to add nix-evaluation-time config checking for nginx, like you did for Varnish.
