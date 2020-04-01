From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 23:40:02 +0000
Message-ID: <61253.rc401971889@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc401310350@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc401310350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401971889
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/machine-learning/resnet/default.nix b/pkgs/data/machine-learning/resnet/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenvNoCC, fetchurl }:
> +let
> +  srcs = {
> +    resnet50 = fetchurl {

I think we'll leave as-is for now, but re-evaluate if/when other packages use this to see if any need tar.gz or if they all need to call `tar`.
