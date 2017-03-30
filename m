From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Best practice: nix derivation in nixpkgs or $project/default.nix?
Date: Thu, 30 Mar 2017 22:57:58 +0000
Message-ID: <24468.c290568609@nixpkgs.nixlore.dev>
In-Reply-To: <24468@nixpkgs.nixlore.dev>
References: <24468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24468#issuecomment-290568609
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not import nix expressions from external sources in nixpkgs. If you want get a package into nixos/nixpkgs, it should added directly to this repo. However a default.nix still makes sense in an upstream project, because it helps contributors/developers to get all build dependencies to get started with the project: 

The package manager nix itself is managed this way: https://github.com/NixOS/nix has a default.nix,
while a separate expression is in https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/nix/default.nix
