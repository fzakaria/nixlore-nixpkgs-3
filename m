From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev rules to support U2F security keys
Date: Sat, 29 Dec 2018 16:55:48 +0000
Message-ID: <53036.c450505778@nixpkgs.nixlore.dev>
In-Reply-To: <53036@nixpkgs.nixlore.dev>
References: <53036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53036#issuecomment-450505778
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to only keep the package `libu2f-host`. This is the way it also handled for other packages that offer udev rules. Splitting it up into separate packages, when the original packages offers the same functionality, just unnecessarily increases the maintenance work.
You wrote a nice `longDescription` for the package. You can add that to `libu2f-host` instead.
Another user friendly option would be to provide a nixos module (see `nixos/modules/hardware/bladeRF.nix` for an example) that takes care of adding the package to `services.udev.packages`.
