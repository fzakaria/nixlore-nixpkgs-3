From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Sat, 31 Jul 2021 13:01:19 +0000
Message-ID: <59842.c890345171@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-890345171
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> declaring for plugins what deps they have. That way we at least keep track of why deps are added. Ideally the plugin itself would also be managed by Nix then.

While that might look like a cleaner approach, would that entail mirroring all of https://plugins.qgis.org/plugins/ (currently 1483 entries) in nixpkgs, augmented by our own assessment of what plugin needs what `pip`-packages? With the low number of people maintaining QGIS related stuff in nixpkgs, this doesn't seem very feasible.

But maybe we can just wait for QGIS/QGIS-Enhancement-Proposals#179 and/or QGIS/QGIS-Enhancement-Proposals#202 to become reality, which would at least put the burden of figuring out / declaring dependencies onto the plugin authors rather than nixpkgs maintainers.
