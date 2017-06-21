From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim is not compiled with clipboard support
Date: Wed, 21 Jun 2017 08:18:47 +0000
Message-ID: <26726.c310002387@nixpkgs.nixlore.dev>
In-Reply-To: <26726@nixpkgs.nixlore.dev>
References: <26726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26726#issuecomment-310002387
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed in `vim_configurable` both `libX11` and `libXt` are present as build inputs, which would lead to compilation with clipboard support.

The oddly named `vimHugeX` is simply a reference to `vim_configurable`, at least in NixOs 17.03 (https://github.com/NixOS/nixpkgs/blob/release-17.03/pkgs/top-level/all-packages.nix#L15549)

I suppose whether this is a bug if a working alternative exists is a matter of taste.
