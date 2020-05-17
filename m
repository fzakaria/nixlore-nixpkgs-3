From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Sun, 17 May 2020 16:14:10 +0000
Message-ID: <88023.c629822223@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-629822223
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may not be the best place to ask but something I've wondered for a while - why does the `unstable` part belong to the version component rather than `pname`? https://nixos.org/nixpkgs/manual/#sec-package-naming explicitly says it should be part of the package name and not the version, and as far as Nix is concerned (`parseDrvName`) everything up to first digit preceded by a `-` is considered the name of the package i.e. `foo-unstable-01-01-1970` parses into `foo-unstable` name and `01-01-1970` version which is not consistent with how many packages specify the individual parts.
