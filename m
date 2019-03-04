From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Mon, 04 Mar 2019 20:30:23 +0000
Message-ID: <55422.rc262229975@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r262229975
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -0,0 +1,62 @@
> +{ fetchurl, lib, pkgs, stdenv, fetchFromGitHub, opencl-headers, cmake, jsoncpp, boost, makeWrapper,

`pkgs` should never be an argument here, after the change suggested above you can remove it. Also you can remove `lib` and `fetchurl` as these aren't used anywhere.
