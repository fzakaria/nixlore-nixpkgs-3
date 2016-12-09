From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openblas fails to compile
Date: Fri, 09 Dec 2016 08:47:00 +0000
Message-ID: <8614.c265963091@nixpkgs.nixlore.dev>
In-Reply-To: <8614@nixpkgs.nixlore.dev>
References: <8614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8614#issuecomment-265963091
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue for nix installations outside of /nix (which seem unchrootable).
Explicitly adding TARGET=NEHALEM just like in the travis build seems to work:
https://github.com/xianyi/OpenBLAS/blob/b09cc3b9bbc5a66aed6cd514c676d043cddbd221/.travis.yml
