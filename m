From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update XBMC to 12.0
Date: Fri, 22 Feb 2013 20:59:50 +0000
Message-ID: <319.c13970921@nixpkgs.nixlore.dev>
In-Reply-To: <319@nixpkgs.nixlore.dev>
References: <319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319#issuecomment-13970921
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this might be a problem due to the nixos.org/tarballs cache. Basically, if you change a tarball's URL but not its hash, fetchurl will check nixos.org/tarballs first and if it finds a file with that hash there, download it with the new name (but of course it's actually still the old file). So when updating taglib you need to do nix-prefetch-url on the tarball first and update the hash.
