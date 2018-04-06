From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: init at 2.0.3.3
Date: Fri, 06 Apr 2018 22:56:23 +0000
Message-ID: <38533.rc179893658@nixpkgs.nixlore.dev>
In-Reply-To: <38533.patch.20f18c7d16f3@nixpkgs.nixlore.dev>
References: <38533@nixpkgs.nixlore.dev> <38533.patch.20f18c7d16f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38533#discussion_r179893658
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicati/default.nix b/pkgs/tools/backup/duplicati/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "duplicati-${version}";
> +  version = "2.0.3.3";
> +  channel = "beta";
> +  build_date = "2018-04-02";
> +
> +  src = fetchurl {

You can use `fetchzip` instead, then the `sourceRoot` and `unzip` as build input isn't needed.
