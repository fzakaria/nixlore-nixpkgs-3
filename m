From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nextcloud-client: 2.3.2 -> 2.5.0-rc1
Date: Sun, 28 Oct 2018 23:20:55 +0000
Message-ID: <49169.c433752045@nixpkgs.nixlore.dev>
In-Reply-To: <49169@nixpkgs.nixlore.dev>
References: <49169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49169#issuecomment-433752045
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully packaged the beta at some point, you may be able to copy some stuff from here: https://github.com/eqyiel/dotfiles/blob/dff548627e65fd06a318de4d38f892768eaec1b0/nix/.config/nixpkgs/packages/nextcloud-client/default.nix

While doing so I encountered runtime errors (segmentation fault) unless I built the package with OpenSSL 1.1, which meant building Qt5 with OpenSSL 1.1 due to propagated inputs: https://github.com/eqyiel/dotfiles/blob/dff548627e65fd06a318de4d38f892768eaec1b0/nix/.config/nixpkgs/packages/all-packages.nix#L96-L112
