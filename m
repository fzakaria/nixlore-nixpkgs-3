From: "Zachaccino" <Zachaccino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unable to find an etc directory with fstab" upon launching NixOS on EC2
Date: Wed, 23 Oct 2019 12:22:19 +0000
Message-ID: <71770.c545417392@nixpkgs.nixlore.dev>
In-Reply-To: <71770@nixpkgs.nixlore.dev>
References: <71770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71770#issuecomment-545417392
X-GitHub-Login: Zachaccino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was resolved by:
1. Build the script using `nix-build -A amazonImage.x86_64-linux nixos/release.nix` in nixpkgs directory.

2. Use `create-amis.sh BUILT_IMAGE_PATH` with minor modifications to `create-amis.sh` can successfully upload the image to EC2.
