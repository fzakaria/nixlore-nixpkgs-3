From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspcud: fix by updating the dependencies
Date: Thu, 03 Nov 2016 00:37:29 +0000
Message-ID: <20086.rc86271820@nixpkgs.nixlore.dev>
In-Reply-To: <20086.patch.db774f50fc1b@nixpkgs.nixlore.dev>
References: <20086@nixpkgs.nixlore.dev> <20086.patch.db774f50fc1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20086#discussion_r86271820
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clingo/default.nix b/pkgs/tools/misc/clingo/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub,
> +  bison, re2c, scons
> +}:
> +
> +let
> +  version = "5.1.0";

Wouldn't it be better if this was inside of `mkDerivation`?
