From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Wed, 09 May 2018 06:53:28 +0000
Message-ID: <39536.c387638890@nixpkgs.nixlore.dev>
In-Reply-To: <39536@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#issuecomment-387638890
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should just patch it to look in ```/run/current-system/sw/etc```. That would avoid the cp call.

To have /etc/iproute2 installed in /run/current-system/sw, you will need to add it to patchsToLink here:

https://github.com/NixOS/nixpkgs/blob/b6ec6fd52531a3f3f4dd0ee63df758beadd91cb5/nixos/modules/config/system-path.nix#L103-L125
