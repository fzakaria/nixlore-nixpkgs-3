From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consider a torrent for build inputs
Date: Thu, 14 Jul 2016 13:04:17 +0000
Message-ID: <16953.c232659319@nixpkgs.nixlore.dev>
In-Reply-To: <16953@nixpkgs.nixlore.dev>
References: <16953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16953#issuecomment-232659319
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've discussed a `fetchTorrent` before but have mostly resisted because unless we build deep support for it into a persistent Nix daemon, `fetchTorrent` as we could implement today would be a terrible "torrent citizen", and would never seed.

Probably more promising is to build support for IPFS into Nix itself. See discussion at https://github.com/NixOS/nix/issues/859 and https://github.com/ipfs/notes/issues/51.

Either way, I don't think most of the work would happen inside nixpkgs, so if you think the above issues don't cover what you want, I'd suggest posting more information on the Nix issue tracker rather than in here.
