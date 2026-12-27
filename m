From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: order after nss-user-lookup.target
Date: Sun, 27 Dec 2026 14:08:01 +0000
Message-ID: <590318.c8122225412@nixpkgs.nixlore.dev>
In-Reply-To: <590318@nixpkgs.nixlore.dev>
References: <590318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590318#issuecomment-8122225412
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the digging!

I think sending a PR to nsncd sounds like a good path forward, including all the context from above. I'd probably only run the dropping privileges to another user codepath if a cmdline arg is given, so it doesn't break existing setups (where nsncd runs as a less-privileged user already, or intentionally needs to keep running as root (?)).
