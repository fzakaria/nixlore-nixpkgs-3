From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 03:18:14 +0000
Message-ID: <48637.rc248527473@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248507070@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248507070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248527473
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/apps/elementary-calculator/default.nix b/pkgs/desktops/elementary/apps/elementary-calculator/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, gtk3, python3, granite, libgee, gobject-introspection
> +, defaultIconTheme, appstream, wrapGAppsHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "calculator";
> +  version = "1.5.1";
> +
> +  name = "elementary-${pname}-${version}";

Well I'm currently using `pname` for something that would be better called `repoName`.
Since I reuse it for the updateScript and for the repo name for fetchFromGitHub.
