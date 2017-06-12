From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Mon, 12 Jun 2017 23:51:42 +0000
Message-ID: <26520.c307966865@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#issuecomment-307966865
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel that we should not provide per-service options that duplicate systemd resource management functionality, because then we could potentially be adding hundreds of such options. Instead users should just use the systemd options, e.g.

@edolstra My reasoning for adding the option is that without it, the *default* experience for NixOS is that the rest of the system gets laggy while nix-build is running. Which can happen as part of auto-updates.

I have no objection to using common options, but I feel that any such solution ought to have the same defaults as this patch.
