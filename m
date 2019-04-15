From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Mon, 15 Apr 2019 15:53:35 +0000
Message-ID: <59368.c483310737@nixpkgs.nixlore.dev>
In-Reply-To: <59368@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#issuecomment-483310737
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR [broke tarball build](https://hydra.nixos.org/build/92258938) due to the missing descriptions on the module options.

(Sorry if the tone seems a bit rough, just stating what I found out.)

* * *

Adding more details, in case it confuses people:

The tarball build is [more strict](https://github.com/NixOS/nixpkgs/blob/7d0db6af7ecc7ae2726da5b661ff9cc21a5a2764/pkgs/top-level/make-tarball.nix#L81-L89) and will abort the build when any warning is produced. I do not know if there are easier methods to catch these warnings other than doing the tarball build.
