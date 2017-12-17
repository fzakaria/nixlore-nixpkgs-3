From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2016 -> 2017
Date: Sun, 17 Dec 2017 08:42:35 +0000
Message-ID: <30332.c352240590@nixpkgs.nixlore.dev>
In-Reply-To: <30332@nixpkgs.nixlore.dev>
References: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332#issuecomment-352240590
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed, we put all sources on tarballs.nixos.org periodically, but that way [currently interacts badly](https://github.com/NixOS/nixpkgs/issues/24683#issuecomment-313017310) with the way fixed-output derivations are done in TeX Live, apparently, and I can't immediately see a simple way around that without losing some guarantees.

Maybe it would be best to just let Hydra build `scheme-full`, getting _outputs_ into the binary cache.  Disadvantage: it wouldn't help those with non-standard nix store location (unless prooted), as even fixed-output builds do change hashes based on that, unfortunately.
