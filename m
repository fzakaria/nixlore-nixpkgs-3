From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Thu, 12 Jan 2017 13:32:48 +0000
Message-ID: <16027.c272163835@nixpkgs.nixlore.dev>
In-Reply-To: <16027@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#issuecomment-272163835
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm doing some testing and get this on rebuild
```
$ nixops deploy
building all machine configurations...
jolly.roger> copying closure...
fleet> closures copied successfully
jolly.roger> updating GRUB 2 menu...
jolly.roger> activating the configuration...
jolly.roger> setting up /etc...
jolly.roger> the following new units were started: geoip-updater-setup.service
jolly.roger> activation finished successfully
fleet> deployment finished successfully
```
This line `the following new units were started: geoip-updater-setup.service` is printed on every redeploy, even if nothing changed.
