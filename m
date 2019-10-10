From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wacomtablet kcm
Date: Thu, 10 Oct 2019 22:44:07 +0000
Message-ID: <68836.r300391534@nixpkgs.nixlore.dev>
In-Reply-To: <68836@nixpkgs.nixlore.dev>
References: <68836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68836#pullrequestreview-300391534
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Testing steps taken:
- paste contents of `pkgs/tools/misc/wacomtablet/default.nix` from this PR into `~/wacom.nix`
- add `(pkgs.libsForQt5.callPackage /home/aaron/wacom.nix { })` to `environment.systemPackages` in `configuration.nix`
- add `services.xserver.wacom.enable = true;` to `configuration.nix`
- type `sudo nixos-rebuild test`
- restart x
- observe working settings manager as well as wacom tablet

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
