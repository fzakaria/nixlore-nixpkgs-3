From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper way to set owner of config file
Date: Thu, 10 Dec 2015 16:37:28 +0000
Message-ID: <11604.c163680873@nixpkgs.nixlore.dev>
In-Reply-To: <11604@nixpkgs.nixlore.dev>
References: <11604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11604#issuecomment-163680873
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot and shouldn't change ownership of files in nix store. If you need that, write stuff in `/etc` with `environment.etc` on nixos.

EDIT: on non-nixos, you have to create some sort of activation script that at runtime copies that config somewhere and changes ownership.
