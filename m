From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Compile binary utility in xf86videointel
Date: Wed, 17 Dec 2014 08:12:15 +0000
Message-ID: <5352.c67289471@nixpkgs.nixlore.dev>
In-Reply-To: <5352@nixpkgs.nixlore.dev>
References: <5352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5352#issuecomment-67289471
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit modified `pkgs/servers/x11/xorg/tarballs-7.7.list` and run a script to regenerate `pkgs/servers/x11/xorg/default.nix`. Your changes would be just overwritten on regeneration.

As mentioned, what you want is best done by adding an entry to `pkgs/servers/x11/xorg/overrides.nix`; you can find many examples in that file.
