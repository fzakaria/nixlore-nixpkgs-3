From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/opengl-driver contains udev
Date: Wed, 17 Dec 2014 15:22:41 +0000
Message-ID: <5371.c67337339@nixpkgs.nixlore.dev>
In-Reply-To: <5371@nixpkgs.nixlore.dev>
References: <5371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5371#issuecomment-67337339
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra because of that error :) it also happened to me with other programs. I feel it's due to some LD_LIBRARY_PATH.

@eduarrrd `nix-store --tree -qR $(readlink -f $(which openvpn))` and understand what's bringing in glibc 2.19. Most probably your nixos system is using a different nixpkgs than what you use with nix-env.
Altro try running `LD_LIBRARY_PATH= openvpn`.
