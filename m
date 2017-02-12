From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added worker to nixpkgs
Date: Sun, 12 Feb 2017 17:04:20 +0000
Message-ID: <22704.rc100697912@nixpkgs.nixlore.dev>
In-Reply-To: <22704@nixpkgs.nixlore.dev>
References: <22704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22704#discussion_r100697912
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
> +stdenv.mkDerivation rec {

Can you indent each line by two spaces, whenever a new brace is opened:

```
stdenv.mkDerivation rec {
  name = "worker;
  # ...
  src = fetchurl {
    url = "http://www.boomerangsworld.de/cms/worker/downloads/${name}-${version}.tar.gz";
  # ...
```
