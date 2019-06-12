From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Wed, 12 Jun 2019 07:34:53 +0000
Message-ID: <53515.c501156247@nixpkgs.nixlore.dev>
In-Reply-To: <53515@nixpkgs.nixlore.dev>
References: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515#issuecomment-501156247
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo That's a different issue (although it is a prerequisite for this issue's relevance). #62719 ensures that layer tarballs are identical so that the layers are deduplicated at the Docker Registry. However, this issue is about that the Docker _Daemon_ will only deduplicate layers if the whole layer stack up to that point matches, since it doesn't differentiate between the layer diff (what the registry cares about, order-independent) and the merged overlay (usually depends on the layer order, doesn't if you use buildLayeredImage, but Docker can't know for sure).
