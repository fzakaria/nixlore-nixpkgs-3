From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubocop: init at 0.47.0
Date: Mon, 16 Jan 2017 17:40:38 +0000
Message-ID: <21934.rc96277510@nixpkgs.nixlore.dev>
In-Reply-To: <21934.patch.cf92e03f96db@nixpkgs.nixlore.dev>
References: <21934@nixpkgs.nixlore.dev> <21934.patch.cf92e03f96db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21934#discussion_r96277510
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rubocop/default.nix b/pkgs/development/tools/rubocop/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, lib, bundlerEnv, ruby, makeWrapper }:
> +
> +bundlerEnv rec {
> +  name = "rubocop-${version}";
> +  version = "0.47.0";

Instead of this it's also possible to use `pname = "rubocop";`. This will automatically extract the version from the `gemset.nix` and hide any bin that are not part of the main "rubocop" package.
