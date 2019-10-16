From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 23:33:22 +0000
Message-ID: <71095.c542933433@nixpkgs.nixlore.dev>
In-Reply-To: <71095@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#issuecomment-542933433
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli I believe @ttuegel documented that we should use libsForQt5.callPackage and reference all dependencies from qt5 as they're in scope. so qt5.qtbase -> qtbase.

How can we know whether to use `libsForQt5.callPackage` or `pkgs.callPackage`, if this depends on the arguments we're called with? I'd rather not move some of the logic outside and clutter `all-packages.nix`…
