From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdlib: init at 1.4.0
Date: Sat, 13 Jul 2019 08:49:41 +0000
Message-ID: <64685.rc303197433@nixpkgs.nixlore.dev>
In-Reply-To: <64685.patch.3f533508d810@nixpkgs.nixlore.dev>
References: <64685@nixpkgs.nixlore.dev> <64685.patch.3f533508d810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64685#discussion_r303197433
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "1.4.0";
> +  name = "tdlib-${version}";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "tdlib";
> +    repo = "td";
> +    rev = "21dee3b1d923f3fdacc711b46ad102b1d0d1439b";

You can directly put `rev = "v${version};` here as the commit is tagged
