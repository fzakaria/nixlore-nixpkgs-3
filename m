From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packr: init at 2.1.0
Date: Sat, 06 Apr 2019 15:53:18 +0000
Message-ID: <59054.rc272799948@nixpkgs.nixlore.dev>
In-Reply-To: <59054.patch.e1cd23414630@nixpkgs.nixlore.dev>
References: <59054@nixpkgs.nixlore.dev> <59054.patch.e1cd23414630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59054#discussion_r272799948
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/packr/default.nix b/pkgs/development/tools/misc/packr/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +let
> +  owner = "gobuffalo";
> +  pname = "packr";
> +  version = "2.1.0";
> +in
> +buildGoModule rec {
> +  name = "${pname}-${version}";

`buildGoModule` does support pname, so you may skip setting the `name` all together.
