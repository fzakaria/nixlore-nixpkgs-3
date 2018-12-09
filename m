From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09: Stable nvidia drivers not compatible with RTX 2070
Date: Sun, 09 Dec 2018 14:41:03 +0000
Message-ID: <51768.c445543377@nixpkgs.nixlore.dev>
In-Reply-To: <51768@nixpkgs.nixlore.dev>
References: <51768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51768#issuecomment-445543377
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try one of the solutions in #49703.

If you don't want to completely switch over to unstable you can try
```nix
unstable = pkgs.fetchurl {
  url = "https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz";
  sha256 = "...";
};
```
and use nvidia through there (like `unstable.linuxPackages_latest.nvidia_x11.stable`
