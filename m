From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lipx: init at 1.2
Date: Fri, 19 Jul 2019 08:49:42 +0000
Message-ID: <65055.rc305260389@nixpkgs.nixlore.dev>
In-Reply-To: <65055.patch.ee9fb46eec3c@nixpkgs.nixlore.dev>
References: <65055@nixpkgs.nixlore.dev> <65055.patch.ee9fb46eec3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65055#discussion_r305260389
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lipx/default.nix b/pkgs/tools/misc/lipx/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "lipx-${version}";
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "kylon";
> +    repo = "Lipx";
> +    rev = "1c01fcff06f1015750ad5461d5c898cba692326d";

Please either move the version to ``unstable-${date}`` or use the commit rev of the "release", which in this case looks like ``e66dc12c6c22c060e5c24fdf2698d7e6c2543b7b`` for 1.2.?
