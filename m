From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Mon, 12 Jun 2017 09:42:51 +0000
Message-ID: <26520.c307740734@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#issuecomment-307740734
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel that we should *not* provide per-service options that duplicate systemd resource management functionality, because then we could potentially be adding hundreds of such options. Instead users should just use the systemd options, e.g.
```
systemd.services.nix-daemon.serviceConfig.CPUWeight = 123;
```

(`nix.daemonNiceLevel` is a legacy option that predates systemd, necessary because we had no such mechanism for Upstart jobs.)

I have no strong feelings about turning on accounting by default, but if it's not the upstream default, then maybe we shouldn't.

BTW, according to the systemd docs, CPUWeight and IOWeight require the unified control group hierarchy. But, AFAIK, we don't enable that yet. (But maybe it works in the hybrid mode, which is the systemd 233 default, I think.)
