From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mtail
Date: Sat, 04 Nov 2017 00:05:05 +0000
Message-ID: <31215.rc148915497@nixpkgs.nixlore.dev>
In-Reply-To: <31215.patch.c3e7e2249b45@nixpkgs.nixlore.dev>
References: <31215@nixpkgs.nixlore.dev> <31215.patch.c3e7e2249b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31215#discussion_r148915497
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/mtail/default.nix b/pkgs/servers/monitoring/mtail/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchFromGitHub, gotools, buildGoPackage }:
> +
> +buildGoPackage rec {
> +  name = "mtail-${version}";
> +  version = "v3.0.0-rc4";

`v` should not be a part of the version, it is only a part of `rev`.

Use commit message `mtail: init at 3.0.0-rc4` (see https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
