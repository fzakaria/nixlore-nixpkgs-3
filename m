From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix infinite recursion in isoImage.isoName
Date: Sat, 02 May 2015 21:52:48 +0000
Message-ID: <7601.c98407687@nixpkgs.nixlore.dev>
In-Reply-To: <7601@nixpkgs.nixlore.dev>
References: <7601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7601#issuecomment-98407687
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Oh, it's not that I've _experienced_ infinite recursion during evaluation, it's just that it _could_ happen. I believe the reason this hasn't presented a problem yet is because `nixos/modules/installer/cd-dvd/installation-cd-base.nix` completely overrides `config.isoImage.isoName`, so as long as that's imported (as it is in `nixos/modules/installer/cd-dvd/installation-cd-minimal.nix` and `nixos/modules/installer/cd-dvd/installation-cd-graphical.nix`), the problem won't come up.

If someone rolls their own ISO image without importing those (or setting their own `isoName`), they _will_ hit an infinite recursion during evaluation, IIUC.
