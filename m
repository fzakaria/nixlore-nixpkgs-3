From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Wed, 16 Dec 2026 23:27:12 +0000
Message-ID: <599530.c7789174127@nixpkgs.nixlore.dev>
In-Reply-To: <599530@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530#issuecomment-7789174127
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, deduplicating the four places (nixos, nixpkgs, pkgs-lib, infra) would be for the best.

I think we can just change those other places to not unpack + repack the tarball into a directory tree, but instead just decompress into a .tar and append the new file(s).
