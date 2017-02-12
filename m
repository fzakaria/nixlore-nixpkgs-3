From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added worker to nixpkgs
Date: Sun, 12 Feb 2017 17:02:35 +0000
Message-ID: <22704.rc100697880@nixpkgs.nixlore.dev>
In-Reply-To: <22704@nixpkgs.nixlore.dev>
References: <22704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22704#discussion_r100697880
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl }:
> +let
> +pkgs = import <nixos> {};
> +in

Please remove the line `pkgs = import <nixos> {};` and import `xorg` in the first line:
```
{ stdenv, fetchurl, xorg }:
```
