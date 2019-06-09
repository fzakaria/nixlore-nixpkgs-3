From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrdox: init at v1.0.0
Date: Sun, 09 Jun 2019 11:44:41 +0000
Message-ID: <62739.rc291834965@nixpkgs.nixlore.dev>
In-Reply-To: <62739.patch.232638475d97@nixpkgs.nixlore.dev>
References: <62739@nixpkgs.nixlore.dev> <62739.patch.232638475d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62739#discussion_r291834965
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/adrdox/default.nix b/pkgs/development/tools/documentation/adrdox/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "adrdox";
> +  version = "v1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "adamdruppe";
> +    repo = "adrdox";
> +    rev = version;

Given comment above this should be `rev = "v${version}";`.
