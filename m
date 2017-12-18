From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-gtk-theme: init at 5.1.1
Date: Mon, 18 Dec 2017 00:34:52 +0000
Message-ID: <32785.rc157385745@nixpkgs.nixlore.dev>
In-Reply-To: <32785.patch.bf75e9b57a53@nixpkgs.nixlore.dev>
References: <32785@nixpkgs.nixlore.dev> <32785.patch.bf75e9b57a53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32785#discussion_r157385745
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/elementary/default.nix b/pkgs/misc/themes/elementary/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "elementary-gtk-theme-${version}";
> +  version = "5.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "elementary";
> +    repo = "stylesheet";
> +    rev = "${version}";

Nitpick: could also be just `rev = version;`
