From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: unpacks from remote if filename contains colon / --force-local should be default
Date: Sat, 09 Mar 2019 15:53:44 +0000
Message-ID: <44213.c471193783@nixpkgs.nixlore.dev>
In-Reply-To: <44213@nixpkgs.nixlore.dev>
References: <44213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44213#issuecomment-471193783
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [some discussion](https://logs.nix.samueldr.com/nixos-security/2018-12-26) in #nixos-security a while ago, there was some agreement that replacing stdenv and system-path's gnutar with libarchive's bsdtar would be worth looking into. libarchive `bsdtar` seems to make efforts to be `gnutar`-compatible, though I would really like to know about cases where that is not so. If this were implemented, I guess some new package would point a `tar` at libarchive's `bsdtar`. I would like to test a whole-nixpkgs rebuild against libarchive bsdtar at some point, but I do not have a Hydra right now.
