From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vultr: init at 1.12.0
Date: Sat, 31 Dec 2016 15:33:45 +0000
Message-ID: <21551.rc94274936@nixpkgs.nixlore.dev>
In-Reply-To: <21551.patch.bd0595ea8026@nixpkgs.nixlore.dev>
References: <21551@nixpkgs.nixlore.dev> <21551.patch.bd0595ea8026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21551#discussion_r94274936
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vultr/default.nix b/pkgs/development/tools/vultr/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "vultr-${version}";
> +  version = "${major}.${minor}.${patch}";
> +  major = "1";
> +  minor = "12";
> +  patch = "0";

The verbosity of major / minor / patch here isn't used anywhere, so a single `version = "1.12.0";` would do nicely here. These major/minor/patch break-outs can make sense sometimes, but unless there is a specific reason only makes it more difficult to update later.
