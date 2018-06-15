From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Crystal: 0.24.2 -> 0.25.0
Date: Fri, 15 Jun 2018 17:41:49 +0000
Message-ID: <41834.rc195815660@nixpkgs.nixlore.dev>
In-Reply-To: <41834.rc195808787@nixpkgs.nixlore.dev>
References: <41834@nixpkgs.nixlore.dev> <41834.rc195808787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41834#discussion_r195815660
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -54,9 +54,13 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "CRYSTAL_CONFIG_VERSION=${version}"
>                  "FLAGS=--no-debug"
>                  "release=1"
> -                "all" "docs"

Because you couldn't `make docs` with the old crystal, so the new crystal had to be built first. We probably should disable paralell builds for this too.
