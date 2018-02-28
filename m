From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Wed, 28 Feb 2018 15:35:04 +0000
Message-ID: <36109.rc171284011@nixpkgs.nixlore.dev>
In-Reply-To: <36109.patch.6ef317bb7ca3@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev> <36109.patch.6ef317bb7ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#discussion_r171284011
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildRustPackage rec {
> +  name = "neovim-gtk-${version}";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "daa84";
> +    repo = "neovim-gtk";
> +    rev = "30b7fc87e1e92ac2bb102fd6af6a960fc75017ac";

This does not seem to be version 0.1.1. Either use `"v${version}"`, or change the version attribute to `unstable-2018-01-02`.
