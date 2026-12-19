From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: wait between restarts
Date: Sat, 19 Dec 2026 03:49:42 +0000
Message-ID: <602259.r6421321046@nixpkgs.nixlore.dev>
In-Reply-To: <602259@nixpkgs.nixlore.dev>
References: <602259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602259#pullrequestreview-6421321046
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for putting this together!
I'm not sure this is the right approach though, agenix and sops-nix deploy secrets during activation before multi-user.target services start, so they should already work fine with sssd.

For files that arrive later out-of-band, unit ordering (After=/Requires=) or a systemd.paths unit (PathExists=) feels like a cleaner fit than relying on a restart loop.
