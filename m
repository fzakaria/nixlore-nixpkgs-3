From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leela-zero: init at 0.16
Date: Wed, 05 Dec 2018 14:08:23 +0000
Message-ID: <51562.rc239078120@nixpkgs.nixlore.dev>
In-Reply-To: <51562.patch.b47d83f793c3@nixpkgs.nixlore.dev>
References: <51562@nixpkgs.nixlore.dev> <51562.patch.b47d83f793c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51562#discussion_r239078120
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/leela-zero/default.nix b/pkgs/games/leela-zero/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "leela-zero-${version}";
> +  version = "0.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "gcp";
> +    repo = "leela-zero";
> +    rev = "4fd6e694ead45b7cbb14ea76c5bdfcbfa662304b";

Pinning to tag is more readable:
```suggestion
    rev = "v${version}";
```
