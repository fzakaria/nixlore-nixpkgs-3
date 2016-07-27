From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv doesn't install make
Date: Wed, 27 Jul 2016 07:40:15 +0000
Message-ID: <17293.c235510105@nixpkgs.nixlore.dev>
In-Reply-To: <17293@nixpkgs.nixlore.dev>
References: <17293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17293#issuecomment-235510105
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `stdenv` should be installed system-wide. To get make, install `pkgs.gnumake`.

Also, `nix-shell` doesn't work well when both `-p` and `-A` are specified: https://github.com/NixOS/nix/issues/955.
