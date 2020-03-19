From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Thu, 19 Mar 2020 10:13:52 +0000
Message-ID: <82932.rc394918601@nixpkgs.nixlore.dev>
In-Reply-To: <82932.r377582544@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev> <82932.r377582544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#discussion_r394918601
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/shell.nix b/doc/shell.nix
> @@ -1,5 +1,6 @@
> -{ pkgs ? import ../. {} }:
> -(import ./default.nix {}).overrideAttrs (x: {
> -  buildInputs = x.buildInputs ++ [ pkgs.xmloscopy pkgs.ruby ];
> +{ pkgs ? import ../. { } }:
> +(import ./default.nix { }).overrideAttrs
> +  (x: {

I think the original version was more readable.
