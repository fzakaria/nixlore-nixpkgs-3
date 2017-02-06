From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wuzz: init at 2017-02-05
Date: Mon, 06 Feb 2017 12:15:36 +0000
Message-ID: <22464.rc99573317@nixpkgs.nixlore.dev>
In-Reply-To: <22464.patch.82a6ea9c6d9b@nixpkgs.nixlore.dev>
References: <22464@nixpkgs.nixlore.dev> <22464.patch.82a6ea9c6d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22464#discussion_r99573317
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wuzz/default.nix b/pkgs/tools/networking/wuzz/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "wuzz";

The version must be embedded in the name, as in `wuzz-${version}`. The `version` attribute is not special; version strings are actually extracted from `name` using `parseDrvName`.
