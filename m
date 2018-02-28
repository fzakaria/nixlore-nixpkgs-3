From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Wed, 28 Feb 2018 15:30:54 +0000
Message-ID: <36109.rc171282520@nixpkgs.nixlore.dev>
In-Reply-To: <36109.patch.6ef317bb7ca3@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev> <36109.patch.6ef317bb7ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#discussion_r171282520
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "neovim-gtk";
> +    rev = "30b7fc87e1e92ac2bb102fd6af6a960fc75017ac";
> +    sha256 = "14yy611b6pgy3qay0g1nnwss66xckz0ljw7ixpsqbwi0imjvda27";
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +
> +  propagatedBuildInputs= [

This definitely should not be propagated – the `wrapGAppsHook` will take care of it.
