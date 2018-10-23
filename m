From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 17:26:04 +0000
Message-ID: <48829.rc227489560@nixpkgs.nixlore.dev>
In-Reply-To: <48829.patch.da889a5c31a7@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev> <48829.patch.da889a5c31a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#discussion_r227489560
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/beta.nix b/pkgs/applications/window-managers/sway/beta.nix
> @@ -0,0 +1,43 @@
> [...]
> +, libXdmcp, wlroots, wayland-protocols
> +, buildDocs ? true
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  pname = "sway-beta";
> +  version = "1.0-beta.1";

I would probably drop "-beta" from pname, because it's already in version.
