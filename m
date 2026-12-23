From: "Vagahbond" <Vagahbond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Wed, 23 Dec 2026 08:27:22 +0000
Message-ID: <573013.c7985466760@nixpkgs.nixlore.dev>
In-Reply-To: <573013@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#issuecomment-7985466760
X-GitHub-Login: Vagahbond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's already a [affine package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/af/affine/package.nix) and a [affine-bin package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/af/affine-bin/package.nix) in nixpkgs, both pointing to the same github repo. Any reason why you repackage it again as `affine-server`? Maybe they should be the same package, eventually with several outputs.

They build the electron app, not the server. The repo it is all pointing to is a big monorepo.
IMO adding the server to the normal package would imply either. 
1. Too much complexity with overridable parameters to know whether people just want the client or the server 
2. Too much stuff in the output that people are likely not going to use 

This is the reason I made a separate package for the server: same repo, different build and output.
 I am open to discussion, maybe I am missing something.
