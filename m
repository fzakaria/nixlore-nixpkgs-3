From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Sun, 06 Jan 2019 19:42:18 +0000
Message-ID: <53515.c451768706@nixpkgs.nixlore.dev>
In-Reply-To: <53515@nixpkgs.nixlore.dev>
References: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515#issuecomment-451768706
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately this is a Docker/storage driver issue (the `lower` file should be tracked externally instead), but we should be able to minimize the impact by sorting the layer list according to the same popularity contest algorithm that is currently used to decide which derivations deserve to become separate layers.
