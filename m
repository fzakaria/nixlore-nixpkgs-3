From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Mon, 09 Apr 2018 07:21:46 +0000
Message-ID: <38577.c379658667@nixpkgs.nixlore.dev>
In-Reply-To: <38577@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#issuecomment-379658667
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a few changes to address a few issues - you can see them here: https://github.com/peterhoeg/nixpkgs/compare/75aaa71339889d7593ccb9ce6dfb8a32b645451f...peterhoeg:zw

 - udev is an alias for systemd, so just use that
 - while technically not wrong, fiddling with installFlags as well as the installFlagsArray bash variable is a little ugly so instead we override the phase which while being a bit more verbose, makes it a lot clearer what is going on (IMO)
 - substituteInPlace i/o sed as it's much easier to read
 - pcfile inside ozw_config wasn't being substituted correctly
 - do not override /etc/openzwave location so we can set it from nixos
 - do not adjust pkg_config_path. If openzwave had its .pc files under usr/lib, that should be fixed instead but that's not the case.
 - drop ```git``` as input - we are not using it
