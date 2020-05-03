From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: add zeek module and fix zeekctl to deploy it.
Date: Sun, 03 May 2020 08:33:14 +0000
Message-ID: <86494.c623074759@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494#issuecomment-623074759
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I even can not deploy the standalone mode of Zeek which installed without the nix-store on NixOS.
- test nix-shell
https://github.com/hardenedlinux/debian-nix-manager/blob/master/pkgs/zeek/zeek-shell/zeek-shell.nix
`nix-shell zeek-shell.nix --command "make -j8 all && sudo make install"`

@tobim if you can deploy it whatever without nix-store or not. Please let me know that. (I can surely no any dynamic files will be generated in nix-store.) Also, you can check the config file which in `/var/lib/zeek/spool/zeekctl-config.sh`.  All of the dynamic file options have been removed to `/var/lib/zeek` path.
