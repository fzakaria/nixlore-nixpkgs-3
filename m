From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage fails while building bulk-layers.drv
Date: Tue, 19 Nov 2019 08:43:32 +0000
Message-ID: <68672.c555395564@nixpkgs.nixlore.dev>
In-Reply-To: <68672@nixpkgs.nixlore.dev>
References: <68672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68672#issuecomment-555395564
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation that fails, `bulk-layers` uses `symlinkJoin`. There is another issue with regards to `symlinkJoin` on WSL (assuming that you are using WSL):

https://github.com/NixOS/nixpkgs/issues/26506
