From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Wed, 29 Apr 2020 04:28:10 +0000
Message-ID: <84826.c620982336@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-620982336
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> long term reproducibility is harder to achieve because we don't know exactly what sources (revision/checksum) are used by this application (sources mirroring is harder)

The source dependencies are built into a giant bundle of info inside the module download derivation - you have a fully copy of the source in module fetcher derivation. If that's not enough, we could modify it to generate a vendor directory which would also include the full raw source.

> source dependencies are not shared across packages

Are they with goBuildPackage?

>users can not know the source dependencies of a package

See answer to first question - but I don't think this is true.

CC @kalbasit
