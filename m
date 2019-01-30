From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Wed, 30 Jan 2019 12:31:49 +0000
Message-ID: <53515.c458927299@nixpkgs.nixlore.dev>
In-Reply-To: <53515@nixpkgs.nixlore.dev>
References: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515#issuecomment-458927299
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly, @baracoder. Currently bLI uses a ["popularity contest" algorithm](https://grahamc.com/blog/nix-and-layered-docker-images) to decide which derivations should be split into separate layers when the number of derivations exceeds `maxLayers`.

According to Graham (I haven't had time to verify this) this is already used to order layers as well, but the layer order (which matters for merging) does not seem to be consistent. I suspect that this might be because of an unstable sorting algorithm somewhere.
