From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowchef: init at 0.5.0
Date: Sun, 05 Apr 2020 02:54:39 +0000
Message-ID: <84305.rc403641128@nixpkgs.nixlore.dev>
In-Reply-To: <84305.rc403634794@nixpkgs.nixlore.dev>
References: <84305@nixpkgs.nixlore.dev> <84305.rc403634794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84305#discussion_r403641128
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowchef/default.nix b/pkgs/applications/window-managers/windowchef/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "windowchef";
> +  version = "v0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "tudurom";
> +    repo   = "windowchef";
> +    rev    = version;

Since `fetchFromGitHub` takes the tarball from the tag, this shouldn't matter. If you're dealing with a raw URL, though, you can do as I did here: `v${version}`, e.g.:

`https://github.com/ajeetdsouza/zoxide/archive/v${version}.tar.gz`

Whatever you need to not have any letters in the package version.
