From: "fex42" <fex42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel driver: Atomic update failure on pipe A
Date: Sun, 14 Apr 2019 20:42:25 +0000
Message-ID: <36172.c483056623@nixpkgs.nixlore.dev>
In-Reply-To: <36172@nixpkgs.nixlore.dev>
References: <36172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36172#issuecomment-483056623
X-GitHub-Login: fex42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be a problem with kernel 4.15 in my case. After adding this line to /etc/nixos/configuration.nix and rebuilding system, this error is gone using kernel 5.0:

  boot.kernelPackages = pkgs.linuxPackages_latest;
