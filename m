From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrim: Add service
Date: Mon, 29 May 2017 10:12:34 +0000
Message-ID: <26205.c304625979@nixpkgs.nixlore.dev>
In-Reply-To: <26205@nixpkgs.nixlore.dev>
References: <26205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26205#issuecomment-304625979
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use the upstream units included in `util-linux`? It looks like we're not currently installing them. If we did, we could just say
```
systemd.packages = [ pkgs.utillinux ];
```
to get the fstrim units.
