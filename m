From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rework stage.nix's extraPkgs
Date: Fri, 13 Jul 2018 14:23:15 +0000
Message-ID: <43079.c404848290@nixpkgs.nixlore.dev>
In-Reply-To: <43079@nixpkgs.nixlore.dev>
References: <43079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43079#issuecomment-404848290
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a pretty critical issue in forceSystem where the .drv is different for each host system. We can probably try to fix it but it could get a little complicated with trying to avoid that bug. Are you just using forceSystem for i686? Maybe we can just point it to pkgsi686Linux.
