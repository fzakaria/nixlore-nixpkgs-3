From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: including syslimits.h fails if glibc is in build inputs
Date: Mon, 27 Jul 2015 13:00:05 +0000
Message-ID: <8962.c125197846@nixpkgs.nixlore.dev>
In-Reply-To: <8962@nixpkgs.nixlore.dev>
References: <8962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8962#issuecomment-125197846
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by adding `gcc49 = cc` to `overrides` in `stdenvLinux` in `pkgs/stdenv/linux/default.nix`, but we'll have to remember to keep that up to date when switching to a newer gcc.
